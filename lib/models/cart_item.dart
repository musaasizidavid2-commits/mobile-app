import 'product.dart';

class CartItem {
  const CartItem({
    required this.product,
    required this.finishName,
    this.size,
    required this.quantity,
  });

  final Product product;
  final String finishName;
  final String? size;
  final int quantity;

  String get key => '${product.id}::$finishName::${size ?? ''}';

  double get lineTotal => product.price * quantity;

  String get variantLabel =>
      size == null ? finishName : '$finishName · $size';

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      finishName: finishName,
      size: size,
      quantity: quantity ?? this.quantity,
    );
  }
}
