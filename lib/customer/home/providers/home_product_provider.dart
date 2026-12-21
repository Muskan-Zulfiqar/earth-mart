import 'package:flutter/foundation.dart';

import '../data/product_repository.dart';
import '../models/product.dart';

/// Manages product filtering and loading state for the home screen.
class HomeProductProvider extends ChangeNotifier {
  HomeProductProvider({this._repository = const ProductRepository()}) {
    _loadProducts();
  }

  final ProductRepository _repository;
  List<Product> _products = const [];
  String _selectedCategory = 'All';
  bool _isLoading = true;
  String? _errorMessage;

  List<Product> get products => List.unmodifiable(_filteredProducts);
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<String> get categories =>
      List.unmodifiable(<String>{'All', ..._products.map((p) => p.category)});

  List<Product> get _filteredProducts {
    if (_selectedCategory == 'All') return _products;
    return _products
        .where((product) => product.category == _selectedCategory)
        .toList();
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

  void retry() {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    _loadProducts();
  }
}
