import 'package:earthmart_app/customer/home/data/product_repository.dart';
import 'package:earthmart_app/customer/home/providers/home_product_provider.dart';
import 'package:earthmart_app/customer/home/providers/wishlist_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('search, category, and PKR range filters combine', () {
    final provider = HomeProductProvider();

    provider.setSearchQuery('milk');
    provider.applyFilters(
      category: 'Dairy & Eggs',
      minPrice: 200,
      maxPrice: 300,
    );

    expect(provider.products.map((product) => product.id), ['milk']);

    provider.setSearchQuery('bread');
    expect(provider.products, isEmpty);
  });

  test('search finds new products and each category has matching products', () {
    final provider = HomeProductProvider();

    provider.setSearchQuery('sindhri');
    expect(provider.products.map((product) => product.id), ['mangoes']);

    provider.setSearchQuery('');
    for (final category in [
      'Fruits',
      'Vegetables',
      'Dairy & Eggs',
      'Bakery',
      'Meat',
    ]) {
      provider.selectCategory(category);
      expect(provider.products, isNotEmpty, reason: category);
      expect(
        provider.products.every((product) => product.category == category),
        isTrue,
        reason: category,
      );
    }
  });

  test('catalog ids, names, and image paths are unique', () {
    final products = const ProductRepository().fetchProducts();

    expect(products, hasLength(23));
    expect(products.map((product) => product.id).toSet(), hasLength(23));
    expect(products.map((product) => product.name).toSet(), hasLength(23));
    expect(
      products.map((product) => product.imageAsset).toSet(),
      hasLength(23),
    );
  });

  test('resetting filters preserves the current search query', () {
    final provider = HomeProductProvider();
    provider.setSearchQuery('bread');
    provider.applyFilters(
      category: 'Dairy & Eggs',
      minPrice: 200,
      maxPrice: 300,
    );

    provider.resetFilters();

    expect(provider.selectedCategory, 'All');
    expect(provider.products.map((product) => product.id), [
      'bread',
      'sourdough',
    ]);
  });

  test('wishlist toggles ids and exposes an unmodifiable set', () {
    final provider = WishlistProvider();

    provider.toggle('apple');
    expect(provider.isFavorite('apple'), isTrue);
    expect(provider.favoriteIds, {'apple'});
    expect(() => provider.favoriteIds.add('milk'), throwsUnsupportedError);

    provider.toggle('apple');
    expect(provider.isFavorite('apple'), isFalse);
    expect(provider.favoriteIds, isEmpty);
  });
}
