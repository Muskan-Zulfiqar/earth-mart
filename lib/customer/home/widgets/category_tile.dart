import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../models/category.dart';

/// Displays a category photo with a selectable label.
class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final Category category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      selected: selected,
      label: category.name,
      child: InkWell(
        key: ValueKey('category-${category.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: SizedBox(
          width: 88,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _CategoryPhoto(category: category, selected: selected),
              const SizedBox(height: 7),
              Text(
                category.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Clips the category image and displays a placeholder if it is unavailable.
class _CategoryPhoto extends StatelessWidget {
  const _CategoryPhoto({required this.category, required this.selected});

  final Category category;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76,
      height: 76,
      padding: EdgeInsets.all(selected ? 2 : 0),
      decoration: BoxDecoration(
        border: selected
            ? Border.all(color: AppColors.categorySelectedBorder, width: 2)
            : null,
        borderRadius: BorderRadius.circular(22),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(selected ? 18 : 22),
        child: SizedBox.expand(
          child: Image.asset(
            category.imageAsset,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.headerSurface,
              alignment: Alignment.center,
              child: const Icon(
                Icons.category_outlined,
                color: AppColors.addressPin,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
