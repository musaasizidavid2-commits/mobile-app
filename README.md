# KOVA — Flutter E-Commerce App

A clean, modern Material 3 e-commerce mobile app built with **Flutter & Dart**.

## Features

- **Storefront (`HomeScreen`)** — Editorial hero banner, live search bar, horizontal category filters (`All`, `Audio`, `Carry`, `Apparel`, `Home`), sort selector (`Featured`, `Price: Low → High`, `Price: High → Low`, `Top Rated`), and a 2-column responsive product grid.
- **Product Details (`ProductDetailScreen`)** — Smooth `Hero` image transitions, star rating & reviews, color/finish swatches, size selector chips, product highlights, quantity stepper, wishlist toggle, and Add to Bag CTA.
- **Shopping Bag (`CartScreen`)** — Free shipping progress bar ($100 threshold), quantity steppers, swipe/button remove, promo code support (`WELCOME10` for 10% off), and subtotal/shipping/total summary.
- **Checkout & Order Confirmation (`CheckoutScreen`)** — Shipping form with validation, one-tap **Fill Demo Info** helper, Standard vs. Express delivery picker, demo payment selector, and instant order confirmation screen.
- **Saved / Wishlist (`SavedScreen`)** — Quick access to favorited products.
- **Order History (`OrdersScreen`)** — Track placed orders with order numbers, timestamps, line items, and delivery details.
- **Zero third-party state bloat** — Uses Flutter's built-in `ChangeNotifier` + `InheritedNotifier` (`StoreScope`) so it runs cleanly across Flutter 3.x with minimal dependencies.

## Getting Started

1. If platform runner folders (`android/`, `ios/`, etc.) are not yet present in this directory, generate them safely with your local Flutter SDK (this keeps `lib/`, `assets/`, `test/`, and `pubspec.yaml` intact):

   ```bash
   flutter create . --project-name kova_store
   ```

2. Fetch packages:

   ```bash
   flutter pub get
   ```

3. Run the app on an emulator, simulator, or physical device:

   ```bash
   flutter run
   ```

4. Run widget tests:

   ```bash
   flutter test
   ```

## Project Structure

```text
lib/
├── main.dart
├── app.dart
├── theme/app_theme.dart
├── models/
│   ├── product.dart
│   ├── cart_item.dart
│   └── order.dart
├── data/sample_products.dart
├── state/store_controller.dart
├── screens/
│   ├── main_shell.dart
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   ├── cart_screen.dart
│   ├── checkout_screen.dart
│   ├── saved_screen.dart
│   └── orders_screen.dart
└── widgets/
    ├── hero_banner.dart
    └── product_card.dart
assets/
└── images/   # 9 local studio product & hero images
```
