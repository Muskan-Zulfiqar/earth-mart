import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:earthmart_app/app.dart';
import 'package:earthmart_app/customer/home/models/product.dart';
import 'package:earthmart_app/customer/home/widgets/category_tile.dart';
import 'package:earthmart_app/customer/home/widgets/home_search_bar.dart';
import 'package:earthmart_app/customer/home/widgets/product_card.dart';
import 'package:earthmart_app/customer/home/widgets/promo_banner.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home screen renders Earth Mart content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EarthMartApp());
    await tester.pump();

    expect(find.byTooltip('Open menu'), findsOneWidget);
    expect(find.text('Islamabad, Pakistan'), findsWidgets);
    expect(find.text('Fresh Summer Harvest!'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('Home top section fits a narrow viewport', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const EarthMartApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('Category tile selects and toggles off on a second tap', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EarthMartApp());
    await tester.pumpAndSettle();

    final fruitsTile = find.byKey(const ValueKey('category-fruits'));
    expect(fruitsTile, findsOneWidget);
    await tester.ensureVisible(fruitsTile);
    await tester.pumpAndSettle();
    await tester.tap(fruitsTile);
    await tester.pumpAndSettle();

    expect(
      tester.widget<CategoryTile>(find.byType(CategoryTile).first).selected,
      isTrue,
    );
    await tester.tap(fruitsTile);
    await tester.pumpAndSettle();

    expect(
      tester.widget<CategoryTile>(find.byType(CategoryTile).first).selected,
      isFalse,
    );
  });

  testWidgets('Product card falls back to its icon when the image fails', (
    WidgetTester tester,
  ) async {
    const product = Product(
      id: 'missing-image',
      name: 'Missing image',
      category: 'Test',
      price: 1,
      unit: '1 item',
      icon: Icons.eco_outlined,
      imageAsset: 'assets/images/products/missing.png',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 220,
              height: 300,
              child: ProductCard(product: product),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.eco_outlined), findsOneWidget);
  });

  testWidgets('Promo banner fits a narrow layout without overflow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 280,
              child: const PromoBanner(
                title: 'Fresh Summer Harvest!',
                subtitle: 'Up to 35% OFF on Orchard Fresh Produce',
                promoCode: 'EARTH35',
                imageAsset: 'assets/images/banners/summer_harvest.png',
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Seasonal Special'), findsOneWidget);
    expect(find.text('Shop Now'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Filter button opens category and PKR range controls', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EarthMartApp());
    await tester.pump();

    await tester.tap(find.byTooltip('Open filters'));
    await tester.pumpAndSettle();

    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Price range'), findsOneWidget);
    expect(find.byType(RangeSlider), findsOneWidget);
    expect(find.text('PKR 180 - 850'), findsOneWidget);
  });

  testWidgets('Menu button opens the Scaffold drawer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EarthMartApp());
    await tester.pump();

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();

    expect(find.text('Fresh groceries, delivered'), findsOneWidget);
  });

  testWidgets('Unavailable voice search displays a SnackBar', (
    WidgetTester tester,
  ) async {
    const speechChannel = MethodChannel('plugin.csdcorp.com/speech_to_text');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      speechChannel,
      (call) async => call.method == 'initialize' ? false : null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        speechChannel,
        null,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: HomeSearchBar(onChanged: (_) {})),
      ),
    );

    await tester.tap(find.byTooltip('Voice search'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Voice search is unavailable. Check speech services and microphone permission.',
      ),
      findsOneWidget,
    );
  });
}
