import 'package:material_ui/material_ui.dart';

/// Plain product data used by the customer home screen.
class Product {
  final String id;
  final String name;
  final String unit;
  final double price;
  final String category;
  final IconData icon;
  final String imageAsset;

  const Product({
    required this.id,
    required this.name,
    required this.unit,
    required this.price,
    required this.category,
    required this.icon,
    required this.imageAsset,
  });
}
