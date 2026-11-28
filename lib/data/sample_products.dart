import 'package:flutter/material.dart';
import '../models/product.dart';

const double kFreeShippingThreshold = 100.0;
const double kStandardShippingFee = 9.0;
const double kExpressShippingFee = 18.0;
const String kValidPromoCode = 'WELCOME10';

const List<Product> kSampleProducts = [
  Product(
    id: 'kova-studio-anc',
    name: 'Studio ANC Headphones',
    subtitle: 'Adaptive noise cancellation · 42h battery',
    category: ProductCategory.audio,
    price: 248,
    compareAtPrice: 289,
    rating: 4.9,
    reviewCount: 318,
    badge: 'Bestseller',
    imageAsset: 'assets/images/headphones.jpg',
    description:
        'Engineered with custom 40mm acoustic drivers and plush memory-foam earcups wrapped in breathable lambskin. Seamless multipoint Bluetooth lets you switch effortlessly between work calls and evening playlists.',
    highlights: [
      'Hybrid adaptive active noise cancellation',
      '42-hour playback with 10-minute USB-C fast charge',
      'Brushed anodized aluminum yoke & foldable carry case',
      'Dual-device Bluetooth 5.4 multipoint connection',
    ],
    finishes: [
      ProductFinish(name: 'Warm Sand', color: Color(0xFFD6CCBE)),
      ProductFinish(name: 'Matte Obsidian', color: Color(0xFF27272A)),
      ProductFinish(name: 'Slate Mist', color: Color(0xFF8E99A2)),
    ],
  ),
  Product(
    id: 'kova-field-backpack',
    name: 'Transit 22L Backpack',
    subtitle: 'Weatherproof recycled nylon · 16" laptop',
    category: ProductCategory.carry,
    price: 165,
    rating: 4.8,
    reviewCount: 204,
    badge: 'Bestseller',
    imageAsset: 'assets/images/backpack.jpg',
    description:
        'A streamlined daily pack crafted from water-resistant 840D recycled ballistic nylon. Features a suspended padded laptop vault, quick-access magnetic top pocket, and luggage pass-through.',
    highlights: [
      'Fits up to 16" laptops in a false-bottom padded sleeve',
      'Water-repellent YKK AquaGuard zippers',
      'Hidden passport pocket & dual internal bottle sleeves',
      '22-liter capacity · 1.05 kg lightweight frame',
    ],
    finishes: [
      ProductFinish(name: 'Charcoal', color: Color(0xFF383A3E)),
      ProductFinish(name: 'Stone Gray', color: Color(0xFFA8A59E)),
      ProductFinish(name: 'Deep Navy', color: Color(0xFF243044)),
    ],
  ),
  Product(
    id: 'kova-court-sneaker',
    name: 'Mono Court Sneaker',
    subtitle: 'Full-grain Italian leather · Natural gum sole',
    category: ProductCategory.apparel,
    price: 158,
    rating: 4.8,
    reviewCount: 162,
    badge: 'New',
    imageAsset: 'assets/images/sneakers.jpg',
    description:
        'Handcrafted in Portugal from supple full-grain calfskin leather with a cushioned footbed and stitched natural rubber cup sole. Breaks in gracefully from day one.',
    highlights: [
      'LWG Gold-rated Italian full-grain leather upper',
      'Breathable calfskin lining with contoured insole',
      'Sidewall-stitched natural gum rubber outsole',
      'Waxed organic cotton laces included',
    ],
    finishes: [
      ProductFinish(name: 'Chalk / Gum', color: Color(0xFFF2F0EB)),
      ProductFinish(name: 'Triple Chalk', color: Color(0xFFE6E4DF)),
      ProductFinish(name: 'Espresso Suede', color: Color(0xFF544237)),
    ],
    sizes: ['US 7', 'US 8', 'US 9', 'US 10', 'US 11', 'US 12'],
  ),
  Product(
    id: 'kova-halo-lamp',
    name: 'Halo Cordless Table Lamp',
    subtitle: 'Brushed brass · 3-step touch dimmer',
    category: ProductCategory.home,
    price: 124,
    rating: 4.9,
    reviewCount: 141,
    badge: 'New',
    imageAsset: 'assets/images/lamp.jpg',
    description:
        'Bring warm, glare-free ambient light to bedside tables, bookshelves, or outdoor dinners. Mouth-blown opal glass rests atop a weighted matte brass base with seamless touch dimming.',
    highlights: [
      'Warm 2700K LED with 3 touch-dimmer levels',
      'Up to 36 hours cordless glow per USB-C charge',
      'Hand-blown matte opal glass diffuser',
      'IP44 splash-resistant for patio evenings',
    ],
    finishes: [
      ProductFinish(name: 'Brushed Brass', color: Color(0xFFC2A878)),
      ProductFinish(name: 'Matte Black', color: Color(0xFF232325)),
      ProductFinish(name: 'Warm Chalk', color: Color(0xFFE8E4DC)),
    ],
  ),
  Product(
    id: 'kova-heavyweight-hoodie',
    name: 'Heavyweight Loopback Hoodie',
    subtitle: '480gsm organic cotton · Relaxed fit',
    category: ProductCategory.apparel,
    price: 112,
    compareAtPrice: 135,
    rating: 4.7,
    reviewCount: 289,
    badge: 'Sale',
    imageAsset: 'assets/images/hoodie.jpg',
    description:
        'Knit from substantial 480gsm combed organic cotton French terry that holds its architectural drape wash after wash. Designed with a double-lined hood and reinforced flatlock seams.',
    highlights: [
      '100% GOTS-certified 480gsm organic cotton',
      'Pre-shrunk and garment-washed for lived-in softness',
      'Double-layer structured hood with zero drawstrings',
      'Boxy modern fit with ribbed cuffs and hem',
    ],
    finishes: [
      ProductFinish(name: 'Forest Sage', color: Color(0xFF5C6756)),
      ProductFinish(name: 'Washed Charcoal', color: Color(0xFF3B3C3E)),
      ProductFinish(name: 'Oatmeal Melange', color: Color(0xFFD8D1C5)),
    ],
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
  ),
  Product(
    id: 'kova-pulse-speaker',
    name: 'Pulse Portable Speaker',
    subtitle: '360° room-filling audio · IP67 waterproof',
    category: ProductCategory.audio,
    price: 139,
    rating: 4.7,
    reviewCount: 118,
    imageAsset: 'assets/images/speaker.jpg',
    description:
        'Tactile acoustic fabric meets precision-milled aluminum in a compact speaker that punches far above its size. Pair two units wirelessly for immersive stereo sound.',
    highlights: [
      '360-degree omnidirectional acoustic dispersion',
      '18-hour battery life & USB-C charging',
      'IP67 dustproof and waterproof enclosure',
      'Tactile milled aluminum top controls',
    ],
    finishes: [
      ProductFinish(name: 'Oatmeal Linen', color: Color(0xFFD8CFC2)),
      ProductFinish(name: 'Graphite', color: Color(0xFF3F4044)),
    ],
  ),
  Product(
    id: 'kova-market-tote',
    name: 'Atelier Canvas Tote',
    subtitle: '18oz organic duck canvas · Bridle leather',
    category: ProductCategory.carry,
    price: 88,
    rating: 4.8,
    reviewCount: 176,
    imageAsset: 'assets/images/tote.jpg',
    description:
        'Built to stand upright on its own with heavyweight 18oz unbleached cotton canvas and vegetable-tanned leather handles that develop a rich patina over years of daily use.',
    highlights: [
      'Self-standing 18oz organic cotton duck canvas',
      'Vegetable-tanned caramel bridle leather straps',
      'Internal zippered pocket & key leash',
      'Fits a 15" laptop, notebook, and daily essentials',
    ],
    finishes: [
      ProductFinish(name: 'Natural Ecru', color: Color(0xFFEAE3D2)),
      ProductFinish(name: 'Olive Canvas', color: Color(0xFF686E59)),
    ],
  ),
  Product(
    id: 'kova-ceramic-tumbler',
    name: 'Roast Insulated Tumbler',
    subtitle: 'Ceramic-lined steel · 12oz / 355ml',
    category: ProductCategory.home,
    price: 38,
    compareAtPrice: 44,
    rating: 4.9,
    reviewCount: 412,
    badge: 'Sale',
    imageAsset: 'assets/images/tumbler.jpg',
    description:
        'Enjoy pure coffee aroma without metallic aftertaste. Double-wall vacuum-insulated stainless steel paired with an ultra-thin ceramic interior coating and leak-proof sip lid.',
    highlights: [
      'True-taste ceramic inner coating prevents metallic flavor',
      'Keeps drinks hot for 6 hours or iced for 14 hours',
      'Leak-proof lockable lid fits standard cup holders',
      'Powder-coated matte finish · BPA-free',
    ],
    finishes: [
      ProductFinish(name: 'Terracotta Clay', color: Color(0xFFB86B52)),
      ProductFinish(name: 'Matte Stone', color: Color(0xFFCFCAC0)),
      ProductFinish(name: 'Ink Black', color: Color(0xFF232325)),
    ],
  ),
];
