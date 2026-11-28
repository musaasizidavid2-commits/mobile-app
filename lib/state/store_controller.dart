import 'dart:math';
import 'package:flutter/widgets.dart';
import '../data/sample_products.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/product.dart';

class StoreController extends ChangeNotifier {
  StoreController({List<Product>? initialProducts})
      : _products = initialProducts ?? kSampleProducts;

  final List<Product> _products;
  final List<CartItem> _cartItems = [];
  final Set<String> _savedIds = <String>{};
  final List<Order> _orders = [];

  ProductCategory _selectedCategory = ProductCategory.all;
  ProductSort _sortBy = ProductSort.featured;
  String _searchQuery = '';
  String? _promoCode;

  List<Product> get products => List.unmodifiable(_products);
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  List<Order> get orders => List.unmodifiable(_orders);
  ProductCategory get selectedCategory => _selectedCategory;
  ProductSort get sortBy => _sortBy;
  String get searchQuery => _searchQuery;
  String? get promoCode => _promoCode;

  int get cartItemCount =>
      _cartItems.fold<int>(0, (sum, item) => sum + item.quantity);

  int get savedCount => _savedIds.length;
  int get orderCount => _orders.length;

  List<Product> get savedProducts =>
      _products.where((p) => _savedIds.contains(p.id)).toList(growable: false);

  bool isSaved(String productId) => _savedIds.contains(productId);

  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    final filtered = _products.where((product) {
      final matchesCategory = _selectedCategory == ProductCategory.all ||
          product.category == _selectedCategory;
      final matchesSearch = query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.subtitle.toLowerCase().contains(query) ||
          product.category.label.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();

    switch (_sortBy) {
      case ProductSort.featured:
        break;
      case ProductSort.priceLowToHigh:
        filtered.sort((a, b) => a.price.compareTo(b.price));
      case ProductSort.priceHighToLow:
        filtered.sort((a, b) => b.price.compareTo(a.price));
      case ProductSort.topRated:
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return filtered;
  }

  double get subtotal =>
      _cartItems.fold<double>(0.0, (sum, item) => sum + item.lineTotal);

  double get discount {
    if (_promoCode == kValidPromoCode) {
      return ((subtotal * 0.10) * 100).round() / 100;
    }
    return 0.0;
  }

  double get discountedSubtotal => max(0.0, subtotal - discount);

  double get amountRemainingForFreeShipping =>
      max(0.0, kFreeShippingThreshold - discountedSubtotal);

  double get freeShippingProgress =>
      (discountedSubtotal / kFreeShippingThreshold).clamp(0.0, 1.0);

  double shippingFeeFor(ShippingMethod method) {
    if (_cartItems.isEmpty) return 0.0;
    if (method == ShippingMethod.express) return kExpressShippingFee;
    return discountedSubtotal >= kFreeShippingThreshold
        ? 0.0
        : kStandardShippingFee;
  }

  double totalFor(ShippingMethod method) =>
      discountedSubtotal + shippingFeeFor(method);

  void setCategory(ProductCategory category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setSort(ProductSort sort) {
    if (_sortBy == sort) return;
    _sortBy = sort;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void resetFilters() {
    _selectedCategory = ProductCategory.all;
    _searchQuery = '';
    _sortBy = ProductSort.featured;
    notifyListeners();
  }

  bool toggleSaved(String productId) {
    final added = _savedIds.add(productId);
    if (!added) {
      _savedIds.remove(productId);
    }
    notifyListeners();
    return added;
  }

  void addToCart({
    required Product product,
    required String finishName,
    String? size,
    int quantity = 1,
  }) {
    final candidate = CartItem(
      product: product,
      finishName: finishName,
      size: size,
      quantity: quantity,
    );
    final index = _cartItems.indexWhere((item) => item.key == candidate.key);
    if (index >= 0) {
      final existing = _cartItems[index];
      _cartItems[index] = existing.copyWith(
        quantity: (existing.quantity + quantity).clamp(1, 20),
      );
    } else {
      _cartItems.add(candidate);
    }
    notifyListeners();
  }

  void updateCartQuantity(String key, int delta) {
    final index = _cartItems.indexWhere((item) => item.key == key);
    if (index < 0) return;
    final nextQty = _cartItems[index].quantity + delta;
    if (nextQty <= 0) {
      _cartItems.removeAt(index);
    } else {
      _cartItems[index] = _cartItems[index].copyWith(quantity: nextQty.clamp(1, 20));
    }
    if (_cartItems.isEmpty) {
      _promoCode = null;
    }
    notifyListeners();
  }

  void removeCartItem(String key) {
    _cartItems.removeWhere((item) => item.key == key);
    if (_cartItems.isEmpty) {
      _promoCode = null;
    }
    notifyListeners();
  }

  String? applyPromoCode(String rawCode) {
    final code = rawCode.trim().toUpperCase();
    if (code.isEmpty) {
      return 'Enter a promo code first.';
    }
    if (code == kValidPromoCode) {
      _promoCode = code;
      notifyListeners();
      return null; // null means success
    }
    return 'Invalid code. Try WELCOME10 for 10% off.';
  }

  void removePromoCode() {
    _promoCode = null;
    notifyListeners();
  }

  Order placeOrder({
    required ShippingAddress address,
    required ShippingMethod shippingMethod,
  }) {
    final rand = Random();
    final orderId = 'KV-${10000 + rand.nextInt(90000)}';
    final shippingCost = shippingFeeFor(shippingMethod);
    final order = Order(
      id: orderId,
      createdAt: DateTime.now(),
      items: List<CartItem>.from(_cartItems),
      subtotal: subtotal,
      discount: discount,
      shippingCost: shippingCost,
      total: discountedSubtotal + shippingCost,
      shippingMethod: shippingMethod,
      address: address,
      promoCode: _promoCode,
    );

    _orders.insert(0, order);
    _cartItems.clear();
    _promoCode = null;
    notifyListeners();
    return order;
  }
}

class StoreScope extends InheritedNotifier<StoreController> {
  const StoreScope({
    super.key,
    required StoreController controller,
    required super.child,
  }) : super(notifier: controller);

  static StoreController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StoreScope>();
    assert(scope != null, 'StoreScope not found in widget tree.');
    return scope!.notifier!;
  }
}
