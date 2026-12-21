import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

/// Supplies dummy product data until a remote repository replaces it.
class ProductRepository {
  const ProductRepository();

  List<Product> fetchProducts() {
    return const [
      Product(
        id: 'avocado',
        name: 'Fresh Avocado',
        category: 'Fruits',
        price: 3.99,
        unit: '1 kg',
        icon: Icons.eco_outlined,
      ),
      Product(
        id: 'tomato',
        name: 'Red Tomato',
        category: 'Vegetables',
        price: 2.49,
        unit: '500 g',
        icon: Icons.local_florist_outlined,
      ),
      Product(
        id: 'apple',
        name: 'Organic Apple',
        category: 'Fruits',
        price: 4.29,
        unit: '1 kg',
        icon: Icons.apple,
      ),
      Product(
        id: 'milk',
        name: 'Fresh Milk',
        category: 'Dairy',
        price: 2.79,
        unit: '1 litre',
        icon: Icons.local_drink_outlined,
      ),
      Product(
        id: 'bread',
        name: 'Whole Wheat Bread',
        category: 'Bakery',
        price: 3.49,
        unit: '400 g',
        icon: Icons.bakery_dining_outlined,
      ),
      Product(
        id: 'broccoli',
        name: 'Green Broccoli',
        category: 'Vegetables',
        price: 2.99,
        unit: '1 piece',
        icon: Icons.grass_outlined,
      ),
    ];
  }
}
