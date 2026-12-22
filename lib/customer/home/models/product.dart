import 'package:material_ui/material_ui.dart';

/// Plain product data used by the customer home screen.
class Product {
  final String id;
  final String name;
  final String unit;
  final double price;
  final double rating;
  final int reviewCount;
  final String? badge;
  final String category;
  final IconData icon;
  final String imageAsset;

  const Product({
    required this.id,
    required this.name,
    required this.unit,
    required this.price,
    required this.rating,
    required this.reviewCount,
    this.badge,
    required this.category,
    required this.icon,
    required this.imageAsset,
  });
}
