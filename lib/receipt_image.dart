import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:kiosk/services/receipt_config.dart';

class ReceiptLine {
  final String name;
  final int qty;
  final double rate; // price charged per unit, tax included
  final double mrp;
  final double? taxPercent; // null when the API did not send it
  final String? taxText; // tax exactly as the server sent it
  final double? cess; // rupees for the whole line, null when not sent
  final String? sizeMl;

  const ReceiptLine({
    required this.name,
    required this.qty,
    required this.rate,
    double? mrp,
    this.taxPercent,
    this.taxText,
    this.cess,
    this.sizeMl,
  }) : mrp = mrp ?? rate;

  double get amount => rate * qty;
}

class ReceiptData {
  final String outletName;
  final String address;
  final String invoiceNo;
  final String date;
  final String paymentMode;
  final double grandTotal;
  final String terminal;
  final String cashier;
  final List<ReceiptLine> lines;
  final ReceiptTax? tax; // from the server; worked out from lines when null
  final double? cess; // from the server; summed from lines when null

  const ReceiptData({
    required this.outletName,
    required this.address,
    required this.invoiceNo,
    required this.date,
    required this.paymentMode,
    required this.grandTotal,
    required this.lines,
    this.terminal = '',
    this.cashier = '',
    this.tax,
    this.cess,
  });
}

/// Tax contained in the bill for one tax rate. Prices include tax and cess,
/// so net = (amount - cess) / (1 + rate) and tax is the rest.
class TaxGroup {
  final double percent;
  final double net;
  final double tax;
  const TaxGroup(this.percent, this.net, this.tax);
}

/// Net value of the whole bill and the tax for each rate.
class ReceiptTax {
  final double net;
  final List<TaxGroup> groups;
  const ReceiptTax(this.net, this.groups);
}

/// Returns null if any line has no tax rate: a partial split would be wrong.
List<TaxGroup>? taxGroups(List<ReceiptLine> lines) {
  final amounts = <double, double>{};
  for (final line in lines) {
    final percent = line.taxPercent;
    if (percent == null) return null;
    amounts[percent] = (amounts[percent] ?? 0) + line.amount - (line.cess ?? 0);
  }
  return amounts.entries.map((e) {
    final net = (e.value / (1 + e.key / 100) * 100).round() / 100;
    return TaxGroup(e.key, net, e.value - net);
  }).toList();
}

final _sizePattern = RegExp(
    r'\(?\s*(\d+(?:\.\d+)?)\s*(ml|l|lt|ltrs?|lit(?:er|re)s?)\b\.?\s*\)?',
    caseSensitive: false);

/// Bottle size in ml from the API unit ("375", "375 ml", "1 L"), else from the
/// name.
String? bottleSizeMl(dynamic unit, String name) {
  final text = unit?.toString().trim() ?? '';
  // A small bare number such as "1" is a count, not a size.
  final bare = double.tryParse(text);
  if (bare != null && bare >= 20) return _plain(bare);
  final match = _sizePattern.firstMatch(text) ?? _sizePattern.firstMatch(name);
  if (match == null) return null;
  final size = double.parse(match.group(1)!);
  return _plain(match.group(2)!.toLowerCase() == 'ml' ? size : size * 1000);
}

String _plain(double v) =>
    v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

/// The size has its own column, so it is dropped from the name.
String nameWithoutSize(String name) {
  final short =
      name.replaceAll(_sizePattern, ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  return short.isEmpty ? name : short;
}

/// Total cess, or null when no line has one.
double? totalCess(List<ReceiptLine> lines) {
  final values = lines.map((l) => l.cess).whereType<double>();
  return values.isEmpty ? null : values.fold<double>(0, (a, b) => a + b);
}

/// Black and white receipt, one byte per dot (1 = black).
class ReceiptImage {
  final int width;
  final int height;
  final Uint8List dots;
  const ReceiptImage(this.width, this.height, this.dots);

  /// Heights of the pieces sent to the printer one after another. Cuts fall
  /// on blank rows so a seam can never run through text.
  List<int> bandHeights({int maxHeight = 256}) {
    bool isBlank(int row) {
      for (var i = row * width; i < (row + 1) * width; i++) {
        if (dots[i] == 1) return false;
      }
      return true;
    }

    final bands = <int>[];
    var start = 0;
    while (start < height) {
      var end = math.min(start + maxHeight, height);
      if (end < height) {
        var cut = end;
        while (cut > start && !isBlank(cut - 1)) {
          cut--;
        }
        if (cut > start) end = cut;
      }
      bands.add(end - start);
      start = end;
    }
    return bands;
  }
}

/// Draws the bill. The whole receipt is an image because the printer's own
/// font can print neither the serif style nor Malayalam.
class ReceiptRenderer {
  // 80mm paper = 576 dots.
  static const double _width = 576;
  static const String _font = 'NotoSerif';
  static const Color _black = Color(0xFF000000);

  final ui.PictureRecorder _recorder = ui.PictureRecorder();
  late final Canvas _canvas = Canvas(_recorder);
  double _y = 0;

  static Future<ReceiptImage> render(ReceiptData data, {Uint8List? logo}) =>
      ReceiptRenderer._()._render(data, logo);

  ReceiptRenderer._();

  Future<ReceiptImage> _render(ReceiptData data, Uint8List? logo) async {
    // Dart never clips this rect; toImage() crops it to the final height.
    _canvas.drawRect(
      const Rect.fromLTWH(0, 0, _width, 100000),
      Paint()..color = const Color(0xFFFFFFFF),
    );

    _y = 16;
    await _logo(logo);
    _centred(ReceiptConfig.title, 27, bold: true);
    _centred(data.outletName.toUpperCase(), 25);
    _centred(data.address.toUpperCase(), 23);
    _y += 24;
    _centred(
      'KGST No : ${ReceiptConfig.kgstNo} CST No : ${ReceiptConfig.cstNo}  '
      'DTD : ${ReceiptConfig.registrationDate}',
      19,
    );
    _centred('GST : ${ReceiptConfig.gstNo}', 19);
    _divider();
    _leftRight('INVOICE NO : ${data.invoiceNo}', 'Dt : ${data.date}', 20);
    _divider();
    _tableHeader();
    _divider();
    for (var i = 0; i < data.lines.length; i++) {
      _tableRow(i + 1, data.lines[i]);
    }
    _y += 10;
    _divider();
    _totals(data);
    if (data.terminal.isNotEmpty || data.cashier.isNotEmpty) {
      _y += 26;
      _leftRight(
        data.terminal.isEmpty ? '' : 'Printed at : ${data.terminal}',
        data.cashier.isEmpty ? '' : 'Cashier : ${data.cashier}',
        19,
      );
    }
    _y += 16;
    return _finish();
  }

  // ---------- sections ----------

  Future<void> _logo(Uint8List? bytes) async {
    if (bytes == null) return;
    const size = 120.0;
    try {
      final codec = await ui.instantiateImageCodec(bytes);
      final image = (await codec.getNextFrame()).image;
      final scale = size / math.max(image.width, image.height);
      final w = image.width * scale, h = image.height * scale;
      _canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        Rect.fromLTWH((_width - w) / 2, _y, w, h),
        Paint()..filterQuality = FilterQuality.medium,
      );
      image.dispose();
      codec.dispose();
      _y += h + 6;
    } catch (e) {
      debugPrint('Receipt logo could not be decoded: $e');
    }
  }

  // Column centres, except the name (left edge) and amount (right edge).
  static const double _nameX = 32;
  static const double _nameWidth = 206;
  static const double _mlX = 270;
  static const double _qtyX = 328;
  static const double _mrpX = 394;
  static const double _taxX = 468;

  void _tableHeader() {
    const size = 20.0;
    final h = _cell('#', 0, 24, size, align: TextAlign.left, bold: true);
    _cell('ITEM NAME', _nameX + _nameWidth / 2, _nameWidth, size, bold: true);
    _cell('ML', _mlX, 56, size, bold: true);
    _cell('QTY', _qtyX, 54, size, bold: true);
    _cell('MRP', _mrpX, 72, size, bold: true);
    _cell('TAX%', _taxX, 66, size, bold: true);
    _cell('AMT', _width, 70, size, align: TextAlign.right, bold: true);
    _y += h;
  }

  void _tableRow(int number, ReceiptLine line) {
    const size = 20.0;
    final percent = line.taxPercent;
    final tax = line.taxText ?? (percent == null ? null : _short(percent));
    _cell('$number', 0, 28, size, align: TextAlign.left);
    _cell(line.sizeMl ?? '-', _mlX, 56, size);
    _cell('${line.qty}', _qtyX, 54, 24);
    _cell(_short(line.mrp), _mrpX, 72, size);
    if (tax != null) _cell(tax, _taxX, 66, size);
    _cell(_short(line.amount), _width, 70, size, align: TextAlign.right);
    final name = _text(line.name.toUpperCase(), size, maxWidth: _nameWidth);
    name.paint(_canvas, Offset(_nameX, _y));
    _y += name.height + 6;
  }

  void _totals(ReceiptData data) {
    final top = _y;
    final subtotal = data.lines.fold<double>(0, (s, l) => s + l.amount);
    final count = data.lines.fold<int>(0, (s, l) => s + l.qty);
    final groups = data.tax?.groups ?? taxGroups(data.lines);
    final cess = data.cess ?? totalCess(data.lines);

    _amountRow('TOTAL Rs.', subtotal, 25);
    _shortDivider();
    if (groups == null) {
      _amountRow('TOTAL QNT $count', null, 20);
    } else {
      final net =
          data.tax?.net ?? groups.fold<double>(0, (s, g) => s + g.net);
      _amountRow('TOTAL QNT $count NET-VALUE Rs.', net, 20);
      for (var i = 0; i < groups.length; i++) {
        final g = groups[i];
        _amountRow('(Tax- ${i + 1} ${_short(g.percent)}% )', g.tax, 20);
      }
    }
    if (cess != null) _amountRow('Cess', cess, 20);
    _shortDivider();
    final paidBottom = _paidStamp(data.paymentMode, top + 24);
    _amountRow('G.TOTAL(RND) Rs.', data.grandTotal, 26, bold: true);
    _shortDivider();
    _y = math.max(_y, paidBottom);
  }

  // Rupee sign in an open circle with a tick, and the payment mode under it.
  double _paidStamp(String mode, double top) {
    const radius = 50.0;
    const centreX = 80.0;
    final centre = Offset(centreX, top + radius);
    final pen = Paint()
      ..color = _black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Gap at the upper right (-72 to -20 degrees) for the tick.
    const degree = math.pi / 180;
    _canvas.drawArc(
      Rect.fromCircle(center: centre, radius: radius),
      -20 * degree,
      308 * degree,
      false,
      pen,
    );
    _canvas.drawPath(
      Path()
        ..moveTo(centre.dx + 24, centre.dy - 36)
        ..lineTo(centre.dx + 34, centre.dy - 25)
        ..lineTo(centre.dx + 56, centre.dy - 46),
      pen,
    );

    // Drawn, not typed, so it does not depend on the font having the glyph.
    final o = centre;
    _canvas.drawPath(
      Path()
        ..moveTo(o.dx - 16, o.dy - 24)
        ..lineTo(o.dx + 17, o.dy - 24)
        ..moveTo(o.dx - 16, o.dy - 11)
        ..lineTo(o.dx + 17, o.dy - 11)
        ..moveTo(o.dx - 16, o.dy - 24)
        ..lineTo(o.dx - 6, o.dy - 24)
        ..cubicTo(
            o.dx + 14, o.dy - 24, o.dx + 14, o.dy + 3, o.dx - 6, o.dy + 3)
        ..lineTo(o.dx - 16, o.dy + 3)
        ..lineTo(o.dx + 9, o.dy + 27),
      pen,
    );

    final label = _text('Paid $mode'.trim(), 21, maxWidth: 190);
    final left = math.max(0.0, centreX - label.width / 2);
    final labelTop = top + radius * 2 + 6;
    label.paint(_canvas, Offset(left, labelTop));
    return labelTop + label.height;
  }

  // ---------- drawing helpers ----------

  TextPainter _text(
    String text,
    double size, {
    bool bold = false,
    double maxWidth = double.infinity,
    TextAlign align = TextAlign.left,
  }) {
    return TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: _font,
          fontSize: size,
          height: 1.3,
          color: _black,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
      textAlign: align,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);
  }

  // One line of text, made smaller if it is wider than [maxWidth].
  TextPainter _fit(String text, double size, double maxWidth,
      {bool bold = false}) {
    final painter = _text(text, size, bold: bold);
    if (painter.width <= maxWidth) return painter;
    return _text(text, size * maxWidth / painter.width * 0.98, bold: bold);
  }

  void _centred(String text, double size, {bool bold = false}) {
    if (text.trim().isEmpty) return;
    final painter = _text(text.trim(), size,
        bold: bold, maxWidth: _width, align: TextAlign.center);
    painter.paint(_canvas, Offset((_width - painter.width) / 2, _y));
    _y += painter.height;
  }

  // [x] is the left edge, centre or right edge depending on [align].
  double _cell(String text, double x, double maxWidth, double size,
      {TextAlign align = TextAlign.center, bool bold = false}) {
    final painter = _fit(text, size, maxWidth, bold: bold);
    final left = switch (align) {
      TextAlign.left => x,
      TextAlign.right => x - painter.width,
      _ => x - painter.width / 2,
    };
    // Share a baseline with normal 20-dot text whatever the size.
    final shift = _baseline(_text('0', 20)) - _baseline(painter);
    painter.paint(_canvas, Offset(left, _y + shift));
    return painter.height;
  }

  double _baseline(TextPainter p) =>
      p.computeDistanceToActualBaseline(TextBaseline.alphabetic);

  void _leftRight(String left, String right, double size) {
    var l = _text(left, size), r = _text(right, size);
    final needed = l.width + r.width + 12;
    if (needed > _width) {
      final smaller = size * _width / needed * 0.98;
      l = _text(left, smaller);
      r = _text(right, smaller);
    }
    l.paint(_canvas, Offset(0, _y));
    r.paint(_canvas, Offset(_width - r.width, _y));
    _y += math.max(l.height, r.height);
  }

  void _amountRow(String label, double? amount, double size,
      {bool bold = false}) {
    final value = _fit(
        amount == null ? '' : amount.toStringAsFixed(2), size, 130,
        bold: bold);
    // Labels end at one edge, moved left only when the amount is very wide.
    final labelRight = math.min(456.0, _width - value.width - 14);
    final text = _fit(label, size, labelRight - 176, bold: bold);
    text.paint(_canvas, Offset(labelRight - text.width, _y));
    value.paint(_canvas, Offset(_width - value.width, _y));
    _y += math.max(text.height, value.height) + 2;
  }

  void _divider() => _dashes(0);
  void _shortDivider() => _dashes(_width - 110);

  void _dashes(double from) {
    _y += 12;
    final paint = Paint()..color = _black;
    for (var x = from; x < _width; x += 12) {
      _canvas.drawRect(Rect.fromLTWH(x, _y, 7, 2), paint);
    }
    _y += 12;
  }

  // 350.0 -> "350", 12.5 -> "12.50"
  static String _short(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);

  Future<ReceiptImage> _finish() async {
    final width = _width.toInt(), height = _y.ceil();
    final picture = _recorder.endRecording();
    final image = await picture.toImage(width, height);
    picture.dispose();
    final rgba = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    image.dispose();

    // Thermal paper has no grey: decide black or white per dot here.
    final dots = Uint8List(width * height);
    for (var i = 0; i < dots.length; i++) {
      final p = i * 4;
      final luma = rgba.getUint8(p) * 0.299 +
          rgba.getUint8(p + 1) * 0.587 +
          rgba.getUint8(p + 2) * 0.114;
      if (luma < 200) dots[i] = 1;
    }
    return ReceiptImage(width, height, dots);
  }
}
