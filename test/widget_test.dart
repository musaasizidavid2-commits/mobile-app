import 'package:flutter_test/flutter_test.dart';
import 'package:kova_store/app.dart';
import 'package:kova_store/data/sample_products.dart';
import 'package:kova_store/models/order.dart';
import 'package:kova_store/models/product.dart';
import 'package:kova_store/state/store_controller.dart';

void main() {
  group('StoreController', () {
    test('adds items, applies WELCOME10 promo, and places an order', () {
      final controller = StoreController();
      final headphones = kSampleProducts.first;

      controller.addToCart(
        product: headphones,
        finishName: headphones.finishes.first.name,
        quantity: 2,
      );

      expect(controller.cartItemCount, 2);
      expect(controller.subtotal, headphones.price * 2);

      final promoError = controller.applyPromoCode('WELCOME10');
      expect(promoError, isNull);
      expect(controller.discount, greaterThan(0));
      expect(controller.shippingFeeFor(ShippingMethod.standard), 0.0);

      final order = controller.placeOrder(
        address: const ShippingAddress(
          fullName: 'Alex Morgan',
          email: 'alex@example.com',
          street: '428 Mercer St',
          city: 'Portland',
          postalCode: '97205',
        ),
        shippingMethod: ShippingMethod.standard,
      );

      expect(order.id, startsWith('KV-'));
      expect(controller.cartItems, isEmpty);
      expect(controller.orders.length, 1);
    });

    test('filters products by category and search query', () {
      final controller = StoreController();

      controller.setCategory(ProductCategory.audio);
      expect(
        controller.filteredProducts.every((p) => p.category == ProductCategory.audio),
        isTrue,
      );

      controller.setCategory(ProductCategory.all);
      controller.setSearchQuery('lamp');
      expect(controller.filteredProducts.length, 1);
      expect(controller.filteredProducts.first.name, contains('Lamp'));
    });
  });

  testWidgets('renders KOVA storefront and bottom navigation tabs', (tester) async {
    await tester.pumpWidget(const KovaStoreApp());

    expect(find.text('KOVA'), findsOneWidget);
    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Bag'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
  });
}
