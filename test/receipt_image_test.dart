import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kiosk/models/save_bill_body.dart';
import 'package:kiosk/models/save_bill_response.dart';
import 'package:kiosk/receipt_image.dart';
import 'package:kiosk/receipt_lines.dart';

const _vodka = ReceiptLine(
    name: 'MGM Orange Kiz Vodka', qty: 1, rate: 350, taxPercent: 251, sizeMl: '375');

ReceiptData _bill(List<ReceiptLine> lines, double total,
        {String mode = 'Cash',
        String outlet = '1011-Powerhouse Road',
        String address = 'Power House Road, Pazhavangady, East Fort'}) =>
    ReceiptData(
      outletName: outlet,
      address: address,
      invoiceNo: '175',
      date: '23/12/2026 20:43:44',
      paymentMode: mode,
      grandTotal: total,
      terminal: 'Term2-Ord',
      cashier: '1048',
      lines: lines,
    );

// Previews go to build/ so the design can be checked without a printer.
Future<void> _savePreview(ReceiptImage r, String name) async {
  final rgba = Uint8List(r.dots.length * 4);
  for (var i = 0; i < r.dots.length; i++) {
    final v = r.dots[i] == 1 ? 0 : 255;
    rgba.setAll(i * 4, [v, v, v, 255]);
  }
  final buffer = await ui.ImmutableBuffer.fromUint8List(rgba);
  final descriptor = ui.ImageDescriptor.raw(buffer,
      width: r.width, height: r.height, pixelFormat: ui.PixelFormat.rgba8888);
  final codec = await descriptor.instantiateCodec();
  final image = (await codec.getNextFrame()).image;
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  File('build/$name.png')
    ..createSync(recursive: true)
    ..writeAsBytesSync(png!.buffer.asUint8List());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Uint8List logo;

  setUpAll(() async {
    final font = FontLoader('NotoSerif')
      ..addFont(rootBundle.load('assets/fonts/NotoSerif-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/NotoSerif-Bold.ttf'));
    await font.load();
    logo = File('assets/images/bevco_logo.png').readAsBytesSync();
  });

  test('tax is split out of the inclusive price', () {
    final group = taxGroups([_vodka])!.single;
    expect(group.net, closeTo(99.72, 0.001));
    expect(group.tax, closeTo(250.28, 0.001));
  });

  test('no tax split when a rate is missing', () {
    expect(
        taxGroups([_vodka, const ReceiptLine(name: 'X', qty: 1, rate: 50)]), isNull);
  });

  test('bottle size comes from the unit, then the name', () {
    expect(bottleSizeMl('375 ML', 'Vodka'), '375');
    expect(bottleSizeMl(750, 'Vodka'), '750');
    expect(bottleSizeMl('BTL', 'Citrus Rum (500 ml)'), '500');
    expect(bottleSizeMl(null, 'MHNEW'), isNull);
    expect(nameWithoutSize('Citrus Rum (500 ml)'), 'Citrus Rum');
    expect(nameWithoutSize('Bro Code Beer 500ml'), 'Bro Code Beer');
  });

  List<ReceiptLine> linesFor(Map<String, dynamic> extra) => buildReceiptLines(
        [PoojaDetails(pooja: 'BACARDI RUM 750 ML', poojaId: 472, qty: 2, rate: 1580.0)],
        [
          Details.fromJson(
              {'pooja': 'Bacardi Rum 750 ml', 'qty': '2', 'rate': '1580.00', ...extra})
        ],
      );

  test('tax and cess are read from details as text or numbers', () {
    for (final extra in [
      {'tax': '251', 'cess': '10.50'},
      {'tax': 251, 'cess': 10.5},
      {'tax': '251.00%', 'cess': ' 10.5 '},
    ]) {
      final lines = linesFor(extra);
      expect(lines.single.taxPercent, 251);
      expect(totalCess(lines), 10.5);
      final group = taxGroups(lines)!.single;
      expect(group.net + group.tax + 10.5, closeTo(3160, 0.001));
    }
  });

  test('missing tax and cess give no value and no error', () {
    for (final extra in <Map<String, dynamic>>[
      {},
      {'tax': null, 'cess': null},
      {'tax': '', 'cess': ''},
    ]) {
      final lines = linesFor(extra);
      expect(lines.single.taxPercent, isNull);
      expect(totalCess(lines), isNull);
      expect(taxGroups(lines), isNull);
    }
    final item = PoojaDetails(pooja: 'X', qty: 1, rate: 5.0, taxPercent: 18);
    expect(buildReceiptLines([item], null).single.taxPercent, 18);
  });

  test('tax is shown exactly as the server sent it', () {
    const shown = {'251': 251.0, '251.00': 251.0, '251%': 251.0, '0': 0.0, 'N/A': null};
    shown.forEach((value, percent) {
      final line = linesFor({'tax': value}).single;
      expect(line.taxText, value);
      expect(line.taxPercent, percent);
    });
    expect(linesFor({'tax': 251}).single.taxText, '251');
    expect(linesFor({'tax': ''}).single.taxText, isNull);
  });

  Map<String, dynamic> response({bool names = true}) => {
        'summary': {
          'total': '1050', 'net_total': '293.45', 'total_tax': '736.55', 'total_cess': '20.00',
          'tax_groups': [
            {'tax_percent': '251', 'net_amount': '293.45', 'tax_amount': '736.55'}
          ],
          'cess_groups': [
            {'cess_per_qty': '20', 'qty': '1', 'cess_amount': '20.00'}
          ],
        },
        'details': [
          {if (names) 'pooja': 'MGM Orange Kiz Vodka 375 ml', 'qty': '1', 'amount': '350',
            'net_amount': '99.72', 'tax_percent': '251', 'tax_amount': '250.28',
            'cess_per_qty': '0', 'cess_amount': '0.00'},
          {if (names) 'pooja': 'Bacardi Rum 750 ml', 'qty': '1', 'amount': '700',
            'net_amount': '193.73', 'tax_percent': '251', 'tax_amount': '486.27',
            'cess_per_qty': '20', 'cess_amount': '20.00'},
        ],
      };
  final cart = [
    PoojaDetails(pooja: 'MGM Orange Kiz Vodka 375 ml', poojaId: 1, qty: 1, rate: 350.0),
    PoojaDetails(pooja: 'Bacardi Rum 750 ml', poojaId: 2, qty: 1, rate: 700.0),
  ];

  test('invoice number is the ERP one, else the bill number or id', () {
    String number(Map<String, dynamic> extra) =>
        Summary.fromJson({'id': 260, ...extra}).invoiceNo;
    const erp = '1024010000016';
    expect(number({'bill_no': '7', 'erp_invoice_no': '$erp\n'}), erp);
    expect(number({'erp_invoice_no': 1024010000016}), erp);
    expect(number({'bill_no': '7', 'erp_invoice_no': ''}), '7');
    expect(number({'bill_no': null, 'erp_invoice_no': null}), '260');
  });

  test('server tax and cess split is used', () {
    for (final names in [true, false]) {
      final bill = SaveBillResponse.fromJson(response(names: names));
      final lines = buildReceiptLines(cart, bill.details);
      expect(lines.map((l) => l.taxText), ['251', '251']);
      expect(lines.map((l) => l.cess), [0, 20]);
      final tax = serverTax(bill.summary)!;
      expect(tax.net, 293.45);
      expect(tax.groups.single.tax, 736.55);
      expect(parseReceiptNumber(bill.summary!.totalCess), 20);
      // The app's own calculation agrees with the server.
      expect(taxGroups(lines)!.single.net, closeTo(293.45, 0.011));
    }
  });

  test('missing or broken server split falls back without error', () {
    for (final extra in <Map<String, dynamic>>[
      {},
      {'tax_groups': null, 'net_total': null, 'total_cess': null},
      {'tax_groups': [], 'net_total': null},
      {'tax_groups': [{'tax_percent': '251'}], 'net_total': '1'},
    ]) {
      expect(serverTax(Summary.fromJson(extra)), isNull);
    }
    expect(serverTax(null), isNull);
  });

  testWidgets('receipts render and split on blank rows', (tester) async {
    await tester.runAsync(() async {
      final sample =
          await ReceiptRenderer.render(_bill([_vodka], 350), logo: logo);
      await _savePreview(sample, 'receipt_sample');
      final long = await ReceiptRenderer.render(
        _bill(const [
          ReceiptLine(name: 'Bro Code Beer', qty: 12, rate: 240, taxPercent: 112, sizeMl: '500'),
          ReceiptLine(
              name: 'Bacardi Limon Original Citrus Rum', qty: 12, rate: 1040.5,
              taxPercent: 251, sizeMl: '1000'),
          _vodka,
        ], 15716,
            mode: 'Card',
            outlet: 'Bevco Kerala State Beverages (M&M) Corporation Ltd',
            address: 'Bevco Tower,Palayam, Vikas Bhavan PO, Trivandrum, KERALA 695033'),
        logo: logo,
      );
      await _savePreview(long, 'receipt_long');

      final withCess = await ReceiptRenderer.render(
          _bill([
            ...linesFor({'tax': '251.00%', 'cess': '10.50'}),
            ...linesFor({'tax': 'N/A'}),
            ...linesFor({'tax': 0}),
          ], 9480), logo: logo);
      await _savePreview(withCess, 'receipt_with_cess');
      final empty =
          await ReceiptRenderer.render(_bill(linesFor({}), 3160), logo: logo);
      await _savePreview(empty, 'receipt_no_tax');

      final bill = SaveBillResponse.fromJson(response());
      final server = await ReceiptRenderer.render(
        ReceiptData(
          outletName: '1011-Powerhouse Road',
          address: 'Power House Road, Pazhavangady, East Fort',
          invoiceNo: '175',
          date: '23/12/2026 20:43:44',
          paymentMode: 'Cash',
          grandTotal: 1050,
          terminal: 'Term2-Ord',
          cashier: '1048',
          lines: buildReceiptLines(cart, bill.details),
          tax: serverTax(bill.summary),
          cess: parseReceiptNumber(bill.summary!.totalCess),
        ),
        logo: logo,
      );
      await _savePreview(server, 'receipt_server_tax');

      for (final r in [sample, long, withCess, empty, server]) {
        expect(r.width, 576);
        final bands = r.bandHeights();
        expect(bands.fold<int>(0, (a, b) => a + b), r.height);
        var row = 0;
        for (final height in bands) {
          expect(height, inInclusiveRange(1, 256));
          row += height;
          expect(r.dots.sublist((row - 1) * 576, row * 576), everyElement(0));
        }
      }
    });
  });
}
