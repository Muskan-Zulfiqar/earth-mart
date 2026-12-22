import '../models/category.dart';

/// Supplies the home-screen categories until a remote catalog is available.
class CategoryRepository {
  const CategoryRepository();

  List<Category> fetchCategories() {
    return const [
      Category(
        id: 'fruits',
        name: 'Fruits',
        imageAsset: 'assets/images/categories/fruits.png',
      ),
      Category(
        id: 'vegetables',
        name: 'Vegetables',
        imageAsset: 'assets/images/categories/vegetables.png',
      ),
      Category(
        id: 'dairy-eggs',
        name: 'Dairy & Eggs',
        imageAsset: 'assets/images/categories/dairy_eggs.png',
      ),
      Category(
        id: 'bakery',
        name: 'Bakery',
        imageAsset: 'assets/images/categories/bakery.png',
      ),
      Category(
        id: 'meat',
        name: 'Meat',
        imageAsset: 'assets/images/categories/meat.jpg',
      ),
    ];
  }
}
