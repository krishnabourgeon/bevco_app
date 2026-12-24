import 'package:kiosk/models/save_bill_body.dart';
import 'package:kiosk/models/save_bill_response.dart';
import 'package:kiosk/receipt_image.dart';

/// Reads "251", "251.00", "251%" or "1,250.50". Null when there is no value.
double? parseReceiptNumber(String? text) {
  final value = double.tryParse((text ?? '').replaceAll(RegExp(r'[%,\s]'), ''));
  return value == null || !value.isFinite || value < 0 ? null : value;
}

/// Bill lines for printing. Every scanned barcode is its own line; other items
/// that are the same are combined. Tax and cess come from the save-bill [details]; without them the
/// tax falls back to the product lookup and cess stays empty.
List<ReceiptLine> buildReceiptLines(
  List<PoojaDetails> items,
  List<Details>? details,
) {
  final merged = <String, ReceiptLine>{};
  for (var i = 0; i < items.length; i++) {
    final p = items[i];
    final name = p.pooja ?? '';
    final rate = double.tryParse('${p.rate}') ?? 0;
    final key = p.serials.isEmpty ? '${p.poojaId ?? name}|$rate' : 'scan $i';

    final matches = _detailsFor(i, items, details ?? const []);
    String? tax;
    double? cess = merged[key]?.cess;
    for (final d in matches.details) {
      final lineTax = d.tax?.trim() ?? '';
      if (lineTax.isNotEmpty) tax ??= lineTax;
      final lineCess = parseReceiptNumber(d.cess);
      if (lineCess != null) cess = (cess ?? 0) + lineCess * matches.share;
    }

    merged[key] = ReceiptLine(
      name: nameWithoutSize(name),
      qty: (merged[key]?.qty ?? 0) + (p.qty ?? 1),
      rate: rate,
      mrp: p.mrp,
      // The server's value is printed as it is. If it is not a number, the
      // tax amount can't be worked out and is left off the bill.
      taxText: tax,
      taxPercent: tax == null ? p.taxPercent : parseReceiptNumber(tax),
      cess: cess,
      sizeMl: p.sizeMl ?? bottleSizeMl(null, name),
    );
  }
  return merged.values.toList();
}

/// Net value, tax and cess as calculated by the server. Null when it did not
/// send a complete split; the app then works it out from the lines.
ReceiptTax? serverTax(Summary? summary) {
  final sent = summary?.taxGroups;
  if (sent == null) return null;
  final groups = <TaxGroup>[];
  for (final g in sent) {
    final percent = parseReceiptNumber(g.taxPercent);
    final net = parseReceiptNumber(g.netAmount);
    final tax = parseReceiptNumber(g.taxAmount);
    if (percent == null || net == null || tax == null) return null;
    groups.add(TaxGroup(percent, net, tax));
  }
  final net = parseReceiptNumber(summary?.netTotal) ??
      (groups.isEmpty ? null : groups.fold<double>(0, (s, g) => s + g.net));
  return net == null ? null : ReceiptTax(net, groups);
}

bool _isBlank(String? s) => (s ?? '').trim().isEmpty;

/// The details for cart item [index], and how much of their cess is its own:
/// all of it, unless the server combined several cart items into one detail.
({List<Details> details, double share}) _detailsFor(
  int index,
  List<PoojaDetails> items,
  List<Details> details,
) {
  double rateOf(PoojaDetails p) => double.tryParse('${p.rate}') ?? 0;
  final item = items[index];
  final found = details
      .where((d) => _isSameProduct(d, item.pooja ?? '', rateOf(item)))
      .toList();
  if (found.isEmpty) {
    // Details without a name can only be paired by position.
    if (details.length != items.length) return (details: [], share: 1);
    final d = details[index];
    final fits =
        _isBlank(d.pooja) && _isBlank(d.poojaMal) && _amountFits(d, item);
    return (details: [if (fits) d], share: 1);
  }

  bool isSame(PoojaDetails p) =>
      p.pooja == item.pooja && rateOf(p) == rateOf(item);
  final same = items.where(isSame).toList();
  if (found.length == same.length) {
    return (details: [found[items.take(index).where(isSame).length]], share: 1);
  }
  final units = same.fold<int>(0, (s, p) => s + (p.qty ?? 1));
  return (details: found, share: units == 0 ? 1 : (item.qty ?? 1) / units);
}

bool _amountFits(Details d, PoojaDetails p) {
  final amount = parseReceiptNumber(d.amount);
  final expected = (double.tryParse('${p.rate}') ?? 0) * (p.qty ?? 1);
  return amount != null && (amount - expected).abs() <= 0.005;
}

// The details carry no product id, so match on name and rate.
bool _isSameProduct(Details d, String name, double rate) {
  String clean(String? s) =>
      (s ?? '').trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  final detailRate = parseReceiptNumber(d.rate);
  if (detailRate != null && (detailRate - rate).abs() > 0.005) return false;
  final wanted = clean(name);
  return wanted.isNotEmpty &&
      (clean(d.pooja) == wanted || clean(d.poojaMal) == wanted);
}
