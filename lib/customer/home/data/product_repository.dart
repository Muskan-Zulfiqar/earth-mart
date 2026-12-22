import '../models/product.dart';
import 'dummy_products.dart';

/// Supplies dummy product data until a remote repository replaces it.
class ProductRepository {
  const ProductRepository();

  List<Product> fetchProducts() => dummyProducts;
}
