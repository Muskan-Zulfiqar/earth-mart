import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/home_product_provider.dart';

part 'filter_sheet_controls.dart';

/// Lets shoppers stage category and PKR price filters before applying them.
class FilterSheet extends StatefulWidget {
  const FilterSheet({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.minimumPrice,
    required this.maximumPrice,
    required this.selectedMinPrice,
    required this.selectedMaxPrice,
  });

  final List<String> categories;
  final String selectedCategory;
  final double minimumPrice;
  final double maximumPrice;
  final double selectedMinPrice;
  final double selectedMaxPrice;

  static Future<void> show(BuildContext context) {
    final provider = context.read<HomeProductProvider>();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => FilterSheet(
        categories: provider.categories,
        selectedCategory: provider.selectedCategory,
        minimumPrice: provider.minimumPrice,
        maximumPrice: provider.maximumPrice,
        selectedMinPrice: provider.selectedMinPrice,
        selectedMaxPrice: provider.selectedMaxPrice,
      ),
    );
  }

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late String _selectedCategory;
  late RangeValues _priceRange;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
    _priceRange = RangeValues(widget.selectedMinPrice, widget.selectedMaxPrice);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _FilterTitle(onClose: () => Navigator.of(context).pop()),
            const SizedBox(height: 20),
            _CategoryFilter(
              categories: widget.categories,
              selectedCategory: _selectedCategory,
              onSelected: (category) =>
                  setState(() => _selectedCategory = category),
            ),
            const SizedBox(height: 22),
            _PriceRangeFilter(
              values: _priceRange,
              minimumPrice: widget.minimumPrice,
              maximumPrice: widget.maximumPrice,
              onChanged: (range) => setState(() => _priceRange = range),
            ),
            const SizedBox(height: 24),
            _FilterActions(onReset: _reset, onApply: _apply),
          ],
        ),
      ),
    );
  }

  void _reset() {
    setState(() {
      _selectedCategory = 'All';
      _priceRange = RangeValues(widget.minimumPrice, widget.maximumPrice);
    });
  }

  void _apply() {
    context.read<HomeProductProvider>().applyFilters(
      category: _selectedCategory,
      minPrice: _priceRange.start,
      maxPrice: _priceRange.end,
    );
    Navigator.of(context).pop();
  }
}
