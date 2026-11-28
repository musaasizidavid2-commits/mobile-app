import 'package:flutter/material.dart';
import '../state/store_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.onBrowseShop,
  });

  final VoidCallback onBrowseShop;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final savedProducts = store.savedProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saved Items',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: savedProducts.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.border.withAlpha(140),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.favorite_border_rounded,
                        size: 30,
                        color: AppColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Nothing saved yet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Tap the heart on any item to keep track of pieces you love.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: onBrowseShop,
                      child: const Text('Browse Collection'),
                    ),
                  ],
                ),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.62,
              ),
              itemCount: savedProducts.length,
              itemBuilder: (context, index) {
                final product = savedProducts[index];
                return ProductCard(
                  product: product,
                  isSaved: true,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ProductDetailScreen(product: product),
                      ),
                    );
                  },
                  onToggleSave: () => store.toggleSaved(product.id),
                  onQuickAdd: () {
                    store.addToCart(
                      product: product,
                      finishName: product.finishes.first.name,
                    );
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(content: Text('Added ${product.name} to bag')),
                      );
                  },
                );
              },
            ),
    );
  }
}
