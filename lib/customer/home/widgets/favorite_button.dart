import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/wishlist_provider.dart';

/// A circular wishlist control that rebuilds only when this product changes.
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select<WishlistProvider, bool>(
      (wishlist) => wishlist.isFavorite(productId),
    );
    final colorScheme = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: () => context.read<WishlistProvider>().toggle(productId),
      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
      style: IconButton.styleFrom(
        backgroundColor: colorScheme.surface,
        foregroundColor: isFavorite
            ? colorScheme.primary
            : colorScheme.onSurfaceVariant,
        minimumSize: const Size(36, 36),
        padding: EdgeInsets.zero,
        shape: const CircleBorder(),
      ),
      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
      iconSize: 20,
    );
  }
}
