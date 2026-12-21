import 'package:earthmart_app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home screen renders Earth Mart content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EarthMartApp());
    await tester.pump();

    expect(find.text('Earth Mart'), findsOneWidget);
    expect(find.text('Fresh & Organic'), findsOneWidget);
    expect(find.text('Popular products'), findsOneWidget);
  });
}
