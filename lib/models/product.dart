// class Product {
//   final String barcode;
//   final String name;
//   final String category;
//   final double price;

//   const Product({
//     required this.barcode,
//     required this.name,
//     required this.category,
//     required this.price,
//   });
// }

class Product {
  final String barcode;
  final String name;
  final String category;
  final double price;
  final int? productId;   // → poojaId sent to preview-bill
  final int? categoryId;  // → deityId sent to preview-bill

  const Product({
    required this.barcode,
    required this.name,
    required this.category,
    required this.price,
    this.productId,
    this.categoryId,
  });
}

class CartItem {
  final Product product;
  final int qty;
  final List<String> serials; // scanned codes → serials sent to save-bill

  const CartItem(this.product, {this.qty = 1, this.serials = const []});

  double get lineTotal => product.price * qty;
  // Lowering the qty drops the most recently scanned serials with it.
  CartItem copyWith({int? qty, List<String>? serials}) {
    final newQty = qty ?? this.qty;
    return CartItem(
      product,
      qty: newQty,
      serials: (serials ?? this.serials).take(newQty).toList(),
    );
  }
}