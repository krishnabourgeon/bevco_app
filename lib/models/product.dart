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
  // Printed on the bill only.
  final double? mrp;
  final double? taxPercent;
  final String? sizeMl;
  // Bill limit of the product's group, e.g. Beer.
  final int? limitGroupId;
  final String? limitGroup;
  final double? limitMl;

  const Product({
    required this.barcode,
    required this.name,
    required this.category,
    required this.price,
    this.productId,
    this.categoryId,
    this.mrp,
    this.taxPercent,
    this.sizeMl,
    this.limitGroupId,
    this.limitGroup,
    this.limitMl,
  });
}

/// The most one bill may contain, in millilitres, for products that have no
/// limit of their own.
const double maxBillMl = 3000;

/// Beer has its own limit; the server's value is used when it sends one.
const int beerGroupId = 2;
const double maxBeerMl = 3500;

/// A limit the bill is over. [group] is empty for the general limit.
class ExceededLimit {
  final String group;
  final double limitMl;
  final double totalMl;
  const ExceededLimit(this.group, this.limitMl, this.totalMl);
}

/// The first limit the bill is over, or null when it is allowed. Each group
/// with its own limit is counted separately and everything else together.
/// Items whose size is not known count as 0.
ExceededLimit? exceededLimit(List<CartItem> items) {
  final groups = <int?, ExceededLimit>{};
  for (final item in items) {
    final p = item.product;
    final isBeer = p.limitGroupId == beerGroupId;
    final own = p.limitMl ?? (isBeer ? maxBeerMl : null);
    final hasOwn = p.limitGroupId != null && own != null;
    final key = hasOwn ? p.limitGroupId : null;
    final before = groups[key];
    final limit = hasOwn ? own : maxBillMl;
    groups[key] = ExceededLimit(
      hasOwn ? (p.limitGroup ?? '') : '',
      before == null || limit < before.limitMl ? limit : before.limitMl,
      (before?.totalMl ?? 0) +
          (double.tryParse(p.sizeMl ?? '') ?? 0) * item.qty,
    );
  }
  for (final g in groups.values) {
    if (g.totalMl > g.limitMl) return g;
  }
  return null;
}

class CartItem {
  final Product product;
  final int qty;
  final List<String> serials; // scanned codes → serials sent to save-bill

  const CartItem(this.product, {this.qty = 1, this.serials = const []});

  double get lineTotal => product.price * qty;
}