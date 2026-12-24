import 'package:flutter_test/flutter_test.dart';
import 'package:kiosk/models/save_bill_body.dart';
import 'package:kiosk/models/save_bill_response.dart';
import 'package:kiosk/provider/homeprovider.dart';
import 'package:kiosk/receipt_image.dart';
import 'package:kiosk/receipt_lines.dart';

PoojaDetails _item(int id, {int qty = 1, List<String> serials = const []}) =>
    PoojaDetails(
        poojaId: id, pooja: 'Rum $id', qty: qty, rate: 700.0, serials: serials);

Details _detail(int id, {String qty = '1', String cess = '20'}) => Details(
    pooja: 'Rum $id', qty: qty, rate: '700', tax: '251', cess: cess);

void main() {
  test('scanned items stay separate, booked items still combine', () {
    final home = HomeProvider();
    home.pooja = [
      _item(1, serials: ['A1']),
      _item(1, serials: ['A2']),
      _item(2),
      _item(2),
    ];
    home.mergeDuplicatePooja();
    expect(home.pooja.map((p) => p.qty), [1, 1, 2]);
    expect(home.pooja.map((p) => p.serials), [['A1'], ['A2'], []]);
    expect(home.grossamount, 2800);
  });

  test('each saved line keeps its own barcode', () {
    final cart = [
      _item(1, serials: ['A1']),
      _item(2, serials: ['B1']),
      _item(1, serials: ['A2']),
    ];
    final bill = [_item(1), _item(2), _item(1)];
    HomeProvider.copySerials(cart, bill);
    expect(bill.map((p) => p.serials), [['A1'], ['B1'], ['A2']]);

    final combined = [_item(1, qty: 2), _item(2)];
    HomeProvider.copySerials(cart, combined);
    expect(combined.map((p) => p.serials), [['A1', 'A2'], ['B1']]);
  });

  test('every barcode prints as its own line and cess is counted once', () {
    final cart = [_item(1, serials: ['A1']), _item(1, serials: ['A2'])];
    for (final details in [
      [_detail(1), _detail(1)],
      [_detail(1, qty: '2', cess: '40')], // combined by the server
    ]) {
      final lines = buildReceiptLines(cart, details);
      expect(lines.map((l) => l.qty), [1, 1]);
      expect(lines.map((l) => l.taxText), ['251', '251']);
      expect(lines.map((l) => l.cess), [20, 20]);
      expect(totalCess(lines), 40);
    }
    final booked = buildReceiptLines(
        [_item(1), _item(1)], [_detail(1), _detail(1)]);
    expect(booked.single.qty, 2);
    expect(booked.single.cess, 40);
  });
}
