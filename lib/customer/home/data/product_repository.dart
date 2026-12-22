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
        price: 850,
        unit: '1 kg',
        icon: Icons.eco_outlined,
        imageAsset: 'assets/images/products/avocado.png',
      ),
      Product(
        id: 'tomato',
        name: 'Red Tomato',
        category: 'Vegetables',
        price: 180,
        unit: '500 g',
        icon: Icons.local_florist_outlined,
        imageAsset: 'assets/images/products/tomato.png',
      ),
      Product(
        id: 'apple',
        name: 'Organic Apple',
        category: 'Fruits',
        price: 650,
        unit: '1 kg',
        icon: Icons.apple,
        imageAsset: 'assets/images/products/apple.png',
      ),
      Product(
        id: 'milk',
        name: 'Fresh Milk',
        category: 'Dairy & Eggs',
        price: 250,
        unit: '1 litre',
        icon: Icons.local_drink_outlined,
        imageAsset: 'assets/images/products/milk.png',
      ),
      Product(
        id: 'bread',
        name: 'Whole Wheat Bread',
        category: 'Bakery',
        price: 220,
        unit: '400 g',
        icon: Icons.bakery_dining_outlined,
        imageAsset: 'assets/images/products/bread.png',
      ),
      Product(
        id: 'broccoli',
        name: 'Green Broccoli',
        category: 'Vegetables',
        price: 320,
        unit: '1 piece',
        icon: Icons.grass_outlined,
        imageAsset: 'assets/images/products/broccoli.png',
      ),
    ];
  }
}
