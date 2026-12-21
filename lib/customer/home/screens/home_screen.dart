import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/home_product_provider.dart';
import '../widgets/category_chip.dart';
import '../widgets/delivery_address_card.dart';
import '../widgets/home_header.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/product_card.dart';
import '../widgets/promo_banner.dart';
import '../widgets/section_header.dart';

/// Customer home screen displaying categories, promotions, and products.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProductProvider>();

    return Scaffold(
      drawer: const Drawer(
        child: SafeArea(
          child: ListTile(
            leading: Icon(Icons.eco_outlined),
            title: Text('Earth Mart'),
            subtitle: Text('Fresh groceries, delivered'),
          ),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: HomeHeader()),
            const SliverToBoxAdapter(
              child: DeliveryAddressCard(
                address: 'Home',
                city: 'Islamabad, Pakistan',
                deliveryTime: '30 mins',
              ),
            ),
            SliverToBoxAdapter(
              child: HomeSearchBar(
                initialQuery: provider.searchQuery,
                onChanged: (query) =>
                    context.read<HomeProductProvider>().setSearchQuery(query),
              ),
            ),
            const SliverToBoxAdapter(
              child: PromoBanner(
                title: 'Fresh Summer Harvest!',
                subtitle: 'Up to 35% OFF on Orchard Fresh Produce',
                promoCode: 'EARTH35',
                imageAsset: 'assets/images/banners/summer_harvest.png',
              ),
            ),
            SliverToBoxAdapter(child: _CategorySection(provider: provider)),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              sliver: _ProductSection(provider: provider),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomNavigation(),
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection({required this.provider});

  final HomeProductProvider provider;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: SectionHeader(title: 'Categories'),
        ),
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: provider.categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = provider.categories[index];
              return CategoryChip(
                label: category,
                selected: provider.selectedCategory == category,
                onTap: () => context.read<HomeProductProvider>().selectCategory(
                  category,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ProductSection extends StatelessWidget {
  const _ProductSection({required this.provider});

  final HomeProductProvider provider;

  @override
  Widget build(BuildContext context) {
    if (provider.isLoading) {
      return const SliverToBoxAdapter(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (provider.errorMessage != null) {
      return SliverToBoxAdapter(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(provider.errorMessage!),
              TextButton(
                onPressed: () => context.read<HomeProductProvider>().retry(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (provider.products.isEmpty) {
      return const SliverToBoxAdapter(
        child: Center(child: Text('No products found')),
      );
    }

    return SliverMainAxisGroup(
      slivers: [
        const SliverToBoxAdapter(
          child: SectionHeader(title: 'Popular products'),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 12)),
        SliverLayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.crossAxisExtent;
            final columns = width >= 900
                ? 4
                : width >= 600
                ? 3
                : 2;
            return SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    ProductCard(product: provider.products[index]),
                childCount: provider.products.length,
              ),
            );
          },
        ),
      ],
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation();

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.grid_view_outlined),
          label: 'Categories',
        ),
        NavigationDestination(
          icon: Icon(Icons.favorite_border),
          label: 'Favorites',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }
}
