import 'package:material_ui/material_ui.dart';

/// Plain product data used by the customer home screen.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.icon,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final String unit;
  final IconData icon;
}
