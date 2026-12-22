import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../models/category.dart';
import 'category_tile.dart';

/// Shows selectable grocery categories and a link to the full category list.
class CategorySection extends StatelessWidget {
  const CategorySection({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategoryTap,
    required this.onSeeAll,
  });

  final List<Category> categories;
  final String selectedCategory;
  final ValueChanged<String> onCategoryTap;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _CategoryHeading(onSeeAll: onSeeAll),
        if (categories.isEmpty)
          SizedBox(
            height: 112,
            child: Center(
              child: Text(
                'No categories available',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          )
        else
          SizedBox(
            height: 112,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: CategoryTile(
                    category: category,
                    selected: selectedCategory == category.name,
                    onTap: () => onCategoryTap(category.name),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

/// Shows the section title and its See all action.
class _CategoryHeading extends StatelessWidget {
  const _CategoryHeading({required this.onSeeAll});

  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Categories',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          TextButton(
            onPressed: onSeeAll,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.bannerStart,
              padding: EdgeInsets.zero,
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('See all'),
                SizedBox(width: 2),
                Icon(Icons.chevron_right, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
