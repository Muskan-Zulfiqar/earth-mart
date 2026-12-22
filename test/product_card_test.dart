import 'package:earthmart_app/customer/home/models/product.dart';
import 'package:earthmart_app/customer/home/providers/wishlist_provider.dart';
import 'package:earthmart_app/customer/home/widgets/product_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Product card falls back to its icon when the image fails', (
    WidgetTester tester,
  ) async {
    const product = Product(
      id: 'missing-image',
      name: 'Missing image',
      category: 'Test',
      price: 1,
      rating: 4.8,
      reviewCount: 1200,
      badge: 'Fresh',
      unit: '1 item',
      icon: Icons.eco_outlined,
      imageAsset: 'assets/images/products/missing.png',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider(
          create: (_) => WishlistProvider(),
          child: Scaffold(
            body: Center(
              child: SizedBox(
                width: 220,
                height: 300,
                child: ProductCard(product: product, onAdd: () {}),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.eco_outlined), findsOneWidget);
    expect(find.text('Fresh'), findsOneWidget);
  });

  testWidgets('Product card toggles favorites and invokes the add callback', (
    WidgetTester tester,
  ) async {
    const product = Product(
      id: 'apple',
      name: 'Organic Apple',
      category: 'Fruits',
      price: 270,
      rating: 4.8,
      reviewCount: 1200,
      unit: '1 kg',
      icon: Icons.apple,
      imageAsset: 'assets/images/products/apple.png',
    );
    var addCount = 0;
    final wishlist = WishlistProvider();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider.value(
          value: wishlist,
          child: Scaffold(
            body: Center(
              child: SizedBox(
                width: 220,
                height: 300,
                child: ProductCard(product: product, onAdd: () => addCount++),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PKR 270'), findsOneWidget);
    expect(find.text('(1.2k)'), findsOneWidget);
    await tester.tap(find.byTooltip('Add to favorites'));
    await tester.pump();
    expect(wishlist.isFavorite('apple'), isTrue);

    await tester.tap(find.text('+ Add'));
    expect(addCount, 1);
  });
}
