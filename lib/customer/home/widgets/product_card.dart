import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import 'favorite_button.dart';

/// Presents a product's photo, rating, details, and add action.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onAdd});

  final Product product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ProductImage(product: product),
            const SizedBox(height: 8),
            _ProductRating(product: product),
            const SizedBox(height: 6),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              product.unit,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
             const Spacer(),
            _ProductPurchaseRow(product: product, onAdd: onAdd),
          ],
        ),
      ),
    );
  }
}

/// Shows the inset product photo with optional badge and favorite action.
class _ProductImage extends StatelessWidget {
  const _ProductImage({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 112,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              product.imageAsset,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => ColoredBox(
                color: colorScheme.primaryContainer,
                child: Icon(
                  product.icon,
                  size: 56,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            if (product.badge != null)
              Positioned(
                top: 8,
                left: 8,
                child: _ProductBadge(label: product.badge!),
              ),
            Positioned(
              top: 6,
              right: 6,
              child: FavoriteButton(productId: product.id),
            ),
          ],
        ),
      ),
    );
  }
}

/// Displays a short green product badge.
class _ProductBadge extends StatelessWidget {
  const _ProductBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: colorScheme.onPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

/// Shows the product rating and a compact review count.
class _ProductRating extends StatelessWidget {
  const _ProductRating({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        Icon(Icons.star, size: 16, color: colorScheme.primary),
        const SizedBox(width: 3),
        Text(
          product.rating.toStringAsFixed(1),
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            '(${_formatReviewCount(product.reviewCount)})',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  String _formatReviewCount(int count) {
    if (count < 1000) return '$count';
    final thousands = (count / 1000).toStringAsFixed(1);
    return '${thousands.replaceFirst(RegExp(r'\.0$'), '')}k';
  }
}

/// Keeps the price and add action aligned along the card's bottom edge.
class _ProductPurchaseRow extends StatelessWidget {
  const _ProductPurchaseRow({required this.product, required this.onAdd});

  final Product product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            'PKR ${product.price.toStringAsFixed(0)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 4),
        FilledButton(
          onPressed: onAdd,
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 40),
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          child: const Text('+ Add'),
        ),
      ],
    );
  }
}
