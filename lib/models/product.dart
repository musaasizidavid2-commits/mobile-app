import 'package:flutter/material.dart';

enum ProductCategory {
  all('All'),
  audio('Audio'),
  carry('Carry'),
  apparel('Apparel'),
  home('Home');

  const ProductCategory(this.label);
  final String label;
}

enum ProductSort {
  featured('Featured'),
  priceLowToHigh('Price: Low to High'),
  priceHighToLow('Price: High to Low'),
  topRated('Top Rated');

  const ProductSort(this.label);
  final String label;
}

class ProductFinish {
  const ProductFinish({
    required this.name,
    required this.color,
  });

  final String name;
  final Color color;
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    required this.price,
    this.compareAtPrice,
    required this.rating,
    required this.reviewCount,
    this.badge,
    required this.imageAsset,
    required this.description,
    required this.highlights,
    required this.finishes,
    this.sizes = const [],
  });

  final String id;
  final String name;
  final String subtitle;
  final ProductCategory category;
  final double price;
  final double? compareAtPrice;
  final double rating;
  final int reviewCount;
  final String? badge;
  final String imageAsset;
  final String description;
  final List<String> highlights;
  final List<ProductFinish> finishes;
  final List<String> sizes;

  bool get hasSizes => sizes.isNotEmpty;
}
