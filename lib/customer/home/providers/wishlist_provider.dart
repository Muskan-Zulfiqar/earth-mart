import 'package:flutter/foundation.dart';

/// Tracks product ids that the customer has added to their wishlist.
class WishlistProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = {};

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  bool isFavorite(String productId) => _favoriteIds.contains(productId);

  void toggle(String productId) {
    if (!_favoriteIds.add(productId)) {
      _favoriteIds.remove(productId);
    }
    notifyListeners();
  }
}
