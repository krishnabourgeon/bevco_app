import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kiosk/confirm_dialog.dart';
import 'package:kiosk/models/product.dart';
import 'package:kiosk/models/product_model.dart';
import 'package:kiosk/provider/homeprovider.dart';
import 'package:kiosk/receipt_image.dart';
import 'package:kiosk/view/bill_screen.dart';
import 'package:provider/provider.dart';

CartItem _bottle(String? ml) => CartItem(
    Product(barcode: 'x', name: 'Rum', category: 'BEVCO', price: 1, sizeMl: ml));

/// Barcodes starting with 2 are 500 ml beer, others 750 ml rum; counts the preview requests.
class _FakeHome extends HomeProvider {
  int previews = 0;

  @override
  Future<ProductModel?> getProduct(String barcodeid) async =>
      ProductModel.fromJson({
        'status': true,
        'data': {
          'product_id': '1', 'price': 700, 'in_stock': true,
          'name': barcodeid.startsWith('2') ? 'Strong Beer' : 'Rum 750 ml',
          if (barcodeid.startsWith('2')) 'bill_limit': _beerLimit,
        },
      });

  @override
  Future<void> getPreviewBill({Function? onSuccess, Function? onFailure}) async {
    previews++;
    onFailure?.call();
  }
}

const _beerLimit = {
  'group_id': 2, 'group': 'Beer', 'limit_type': 'ml', 'limit': 3500,
  'item_volume_ml': 500, 'max_qty': 7,
};

void main() {
  test('sizes are read in ml and litres', () {
    expect(bottleSizeMl('1 L', 'Rum'), '1000');
    expect(bottleSizeMl('BTL', 'Rum 1.5 Ltr'), '1500');
    expect(bottleSizeMl('187.5 ml', 'Wine'), '187.5');
    expect(bottleSizeMl('1', 'Rum 750 ml'), '750');
    expect(nameWithoutSize('Rum 1 Litre'), 'Rum');
    expect(bottleSizeMl(null, 'Citrus Lemon 12 Large'), isNull);
  });

  test('bill_limit is read, and bad values give no error', () {
    Data read(dynamic limit) =>
        Data.fromJson({'product_id': '3563', 'bill_limit': limit});
    final beer = read(_beerLimit).billLimit!;
    expect((beer.groupId, beer.group), (2, 'Beer'));
    expect((beer.limitMl, beer.itemVolumeMl), (3500, 500));
    expect(read({..._beerLimit, 'group_id': '2', 'limit': '3500'})
        .billLimit!.limitMl, 3500);
    expect(read({..._beerLimit, 'limit_type': 'qty', 'limit': 6})
        .billLimit!.limitMl, isNull);
    expect(read(<String, dynamic>{}).billLimit!.limitMl, isNull);
    expect(read(null).billLimit, isNull);
    expect(read([]).billLimit, isNull);
  });

  test('beer has its own limit and the rest share 3000 ml', () {
    List<CartItem> beers(int n, {double? limit}) => List.filled(
        n,
        CartItem(Product(
            barcode: 'b', name: 'Beer', category: 'BEVCO', price: 1,
            sizeMl: '500', limitGroupId: 2, limitGroup: 'Beer', limitMl: limit)));
    List<CartItem> rum(int n) => List.filled(n, _bottle('750'));

    for (final limit in [3500.0, null]) {
      expect(exceededLimit(beers(7, limit: limit)), isNull);
      final over = exceededLimit(beers(8, limit: limit))!;
      expect((over.group, over.limitMl, over.totalMl), ('Beer', 3500, 4000));
    }
    expect(exceededLimit([...beers(7), ...rum(4)]), isNull);
    expect(exceededLimit([...beers(7), ...rum(5)])!.group, '');
    expect(exceededLimit([_bottle(null), ...rum(4)]), isNull);
    expect(exceededLimit([]), isNull);
  });

  testWidgets('Continue is blocked above the limits only', (tester) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('punnyam_kiosk_kadampuzha/beep'), (_) async => null);
    final home = _FakeHome();
    await tester.pumpWidget(ChangeNotifierProvider<HomeProvider>.value(
      value: home,
      child: ScreenUtilInit(
        designSize: const Size(1920, 1080),
        builder: (_, __) => const MaterialApp(home: BillScreen()),
      ),
    ));

    Future<void> scan(String code) async {
      for (final digit in code.split('')) {
        final key = LogicalKeyboardKey(digit.codeUnitAt(0));
        await tester.sendKeyEvent(key, character: digit);
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      await tester.pump();
    }

    for (var i = 1; i <= 4; i++) {
      await scan('100$i');
    }
    expect(find.text('Items (4)'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(home.previews, 1); // exactly 3000 ml is allowed

    await scan('1005');
    expect(find.text('Items (5)'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Limit is 3000 ml per bill'), findsOneWidget);
    expect(find.textContaining('3750 ml'), findsOneWidget);
    expect(find.text('Cancel'), findsNothing);
    expect(home.previews, 1);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Items (5)'), findsOneWidget);

    await tester.tap(find.text('Clear all'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear all').last);
    await tester.pumpAndSettle();
    for (var i = 1; i <= 7; i++) {
      await scan('200$i');
    }
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(home.previews, 2); // exactly 3500 ml of beer is allowed

    await scan('2008');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Beer limit is 3500 ml per bill'), findsOneWidget);
    expect(find.textContaining('4000 ml of Beer'), findsOneWidget);
    expect(home.previews, 2);
  });

  testWidgets('the confirm dialog still has Cancel', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (c) => TextButton(
          onPressed: () => showConfirmDialog(c,
              title: 't', message: 'm', confirmLabel: 'Remove'),
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Cancel'), findsOneWidget);
  });
}
