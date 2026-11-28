import 'cart_item.dart';

enum ShippingMethod {
  standard('Standard', '4–6 business days'),
  express('Express Air', '1–2 business days');

  const ShippingMethod(this.label, this.eta);
  final String label;
  final String eta;
}

class ShippingAddress {
  const ShippingAddress({
    required this.fullName,
    required this.email,
    required this.street,
    required this.city,
    required this.postalCode,
  });

  final String fullName;
  final String email;
  final String street;
  final String city;
  final String postalCode;
}

class Order {
  const Order({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.shippingCost,
    required this.total,
    required this.shippingMethod,
    required this.address,
    this.promoCode,
    this.status = 'Confirmed',
  });

  final String id;
  final DateTime createdAt;
  final List<CartItem> items;
  final double subtotal;
  final double discount;
  final double shippingCost;
  final double total;
  final ShippingMethod shippingMethod;
  final ShippingAddress address;
  final String? promoCode;
  final String status;

  int get totalItemCount =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);
}
