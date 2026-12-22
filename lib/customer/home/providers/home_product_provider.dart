import 'package:flutter/foundation.dart' hide Category;

import '../data/category_repository.dart';
import '../data/product_repository.dart';
import '../models/category.dart';
import '../models/product.dart';

/// Manages product search, filtering, and loading state for the home screen.
class HomeProductProvider extends ChangeNotifier {
  HomeProductProvider({
    this._repository = const ProductRepository(),
    this._categoryRepository = const CategoryRepository(),
  }) {
    _categoryItems = _categoryRepository.fetchCategories();
    _loadProducts();
  }

  final ProductRepository _repository;
  final CategoryRepository _categoryRepository;
  List<Product> _products = const [];
  List<Category> _categoryItems = const [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  double? _selectedMinPrice;
  double? _selectedMaxPrice;
  bool _isLoading = true;
  String? _errorMessage;

  List<Product> get products => List.unmodifiable(_filteredProducts);
  List<Category> get categoryItems => List.unmodifiable(_categoryItems);
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  double get minimumPrice => _products.isEmpty
      ? 0
      : _products
            .map((product) => product.price)
            .reduce((lower, price) => price < lower ? price : lower);
  double get maximumPrice {
    if (_products.isEmpty) return 1;
    final highestPrice = _products
        .map((product) => product.price)
        .reduce((higher, price) => price > higher ? price : higher);
    return highestPrice > minimumPrice ? highestPrice : minimumPrice + 1;
  }

  double get selectedMinPrice => _selectedMinPrice ?? minimumPrice;
  double get selectedMaxPrice => _selectedMaxPrice ?? maximumPrice;

  List<String> get categories => List.unmodifiable(<String>{
    'All',
    ..._categoryItems.map((category) => category.name),
  });

  List<Product> get _filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    final minPrice = _selectedMinPrice ?? minimumPrice;
    final maxPrice = _selectedMaxPrice ?? maximumPrice;
    return _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
      final matchesPrice =
          product.price >= minPrice && product.price <= maxPrice;
      return matchesCategory && matchesQuery && matchesPrice;
    }).toList();
  }

  void _loadProducts() {
    try {
      _products = _repository.fetchProducts();
      _isLoading = false;
      _errorMessage = null;
    } catch (_) {
      _products = const [];
      _isLoading = false;
      _errorMessage = 'We could not load products.';
    }
    notifyListeners();
  }

  void selectCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void applyFilters({
    required String category,
    required double minPrice,
    required double maxPrice,
  }) {
    final lowerPrice = minPrice <= maxPrice ? minPrice : maxPrice;
    final upperPrice = minPrice <= maxPrice ? maxPrice : minPrice;
    if (_selectedCategory == category &&
        _selectedMinPrice == lowerPrice &&
        _selectedMaxPrice == upperPrice) {
      return;
    }

    _selectedCategory = category;
    _selectedMinPrice = lowerPrice;
    _selectedMaxPrice = upperPrice;
    notifyListeners();
  }

  void resetFilters() {
    if (_selectedCategory == 'All' &&
        _selectedMinPrice == null &&
        _selectedMaxPrice == null) {
      return;
    }

    _selectedCategory = 'All';
    _selectedMinPrice = null;
    _selectedMaxPrice = null;
    notifyListeners();
  }

  void retry() {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    _loadProducts();
  }
}
