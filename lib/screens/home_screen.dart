import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/store_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/hero_banner.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onOpenCartTab,
  });

  final VoidCallback onOpenCartTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _openProductDetail(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(product: product),
      ),
    );
  }

  void _scrollToCatalog() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      240,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final products = store.filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.ink,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'K',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'KOVA',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 3.0,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Open Bag',
            onPressed: widget.onOpenCartTab,
            icon: Badge.count(
              count: store.cartItemCount,
              isLabelVisible: store.cartItemCount > 0,
              backgroundColor: AppColors.accent,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Promo Strip
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              color: AppColors.ink,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              child: const Text(
                'Free shipping over \$100  ·  Use WELCOME10 for 10% off',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFE4E4E7),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          // Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: TextField(
                controller: _searchController,
                onChanged: store.setSearchQuery,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search headphones, backpacks, sneakers...',
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: AppColors.inkMuted,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.inkMuted,
                    size: 20,
                  ),
                  suffixIcon: store.searchQuery.isNotEmpty
                      ? IconButton(
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            store.setSearchQuery('');
                          },
                          icon: const Icon(Icons.close_rounded, size: 18),
                        )
                      : null,
                ),
              ),
            ),
          ),

          // Hero Banner (hide while actively searching so results jump to top)
          if (store.searchQuery.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
                child: HeroBanner(
                  onShopCollection: () {
                    store.setCategory(ProductCategory.all);
                    _scrollToCatalog();
                  },
                  onExploreAudio: () {
                    store.setCategory(ProductCategory.audio);
                    _scrollToCatalog();
                  },
                ),
              ),
            ),

          // Category Filter Chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: ProductCategory.values.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = ProductCategory.values[index];
                  final selected = store.selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category.label),
                    selected: selected,
                    showCheckmark: false,
                    onSelected: (_) => store.setCategory(category),
                    selectedColor: AppColors.ink,
                    backgroundColor: AppColors.surface,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.ink,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    side: BorderSide(
                      color: selected ? AppColors.ink : AppColors.border,
                    ),
                    shape: const StadiumBorder(),
                  );
                },
              ),
            ),
          ),

          // Count & Sort Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
              child: Row(
                children: [
                  Text(
                    '${products.length} ${products.length == 1 ? 'product' : 'products'}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const Spacer(),
                  PopupMenuButton<ProductSort>(
                    initialValue: store.sortBy,
                    onSelected: store.setSort,
                    itemBuilder: (_) => ProductSort.values
                        .map(
                          (sort) => PopupMenuItem<ProductSort>(
                            value: sort,
                            child: Text(sort.label),
                          ),
                        )
                        .toList(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.tune_rounded,
                            size: 14,
                            color: AppColors.ink,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            store.sortBy.label,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Product Grid or Empty State
          if (products.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.search_off_rounded,
                      size: 48,
                      color: AppColors.inkMuted,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'No matching products',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Try a different keyword or reset your filters.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: () {
                        _searchController.clear();
                        store.resetFilters();
                      },
                      child: const Text('Reset Filters'),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = products[index];
                    return ProductCard(
                      product: product,
                      isSaved: store.isSaved(product.id),
                      onTap: () => _openProductDetail(product),
                      onToggleSave: () {
                        final added = store.toggleSaved(product.id);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                added
                                    ? 'Saved ${product.name}'
                                    : 'Removed ${product.name}',
                              ),
                            ),
                          );
                      },
                      onQuickAdd: () {
                        store.addToCart(
                          product: product,
                          finishName: product.finishes.first.name,
                        );
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text('Added ${product.name} to bag'),
                              action: SnackBarAction(
                                label: 'View Bag',
                                textColor: const Color(0xFFFCD34D),
                                onPressed: widget.onOpenCartTab,
                              ),
                            ),
                          );
                      },
                    );
                  },
                  childCount: products.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
