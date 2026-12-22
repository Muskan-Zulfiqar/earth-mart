import 'package:earthmart_app/customer/home/providers/home_product_provider.dart';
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
    expect(provider.products.map((product) => product.id), ['bread']);
  });
}
