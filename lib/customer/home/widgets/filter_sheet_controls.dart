part of 'filter_sheet.dart';

/// Displays the filter title and dismiss control.
class _FilterTitle extends StatelessWidget {
  const _FilterTitle({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text('Filters', style: Theme.of(context).textTheme.titleLarge),
        ),
        IconButton(
          tooltip: 'Close filters',
          onPressed: onClose,
          icon: const Icon(Icons.close),
        ),
      ],
    );
  }
}

/// Lets shoppers select one product category.
class _CategoryFilter extends StatelessWidget {
  const _CategoryFilter({
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Category', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: categories
              .map(
                (category) => ChoiceChip(
                  label: Text(category),
                  selected: selectedCategory == category,
                  onSelected: (_) => onSelected(category),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

/// Shows the selected PKR range and lets shoppers adjust both bounds.
class _PriceRangeFilter extends StatelessWidget {
  const _PriceRangeFilter({
    required this.values,
    required this.minimumPrice,
    required this.maximumPrice,
    required this.onChanged,
  });

  final RangeValues values;
  final double minimumPrice;
  final double maximumPrice;
  final ValueChanged<RangeValues> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Price range',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Text(
              'PKR ${values.start.round()} - ${values.end.round()}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        RangeSlider(
          values: values,
          min: minimumPrice,
          max: maximumPrice,
          labels: RangeLabels(
            'PKR ${values.start.round()}',
            'PKR ${values.end.round()}',
          ),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

/// Provides reset and apply actions for the filter sheet.
class _FilterActions extends StatelessWidget {
  const _FilterActions({required this.onReset, required this.onApply});

  final VoidCallback onReset;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(onPressed: onReset, child: const Text('Reset')),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton(onPressed: onApply, child: const Text('Apply')),
        ),
      ],
    );
  }
}
