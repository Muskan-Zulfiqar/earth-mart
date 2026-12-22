import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'customer/home/providers/home_product_provider.dart';
import 'customer/home/providers/wishlist_provider.dart';
import 'customer/home/screens/home_screen.dart';

/// The root widget that registers app-wide providers and theme.
class EarthMartApp extends StatelessWidget {
  const EarthMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProductProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
      ],
      child: MaterialApp(
        title: 'Earth Mart',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const HomeScreen(),
      ),
    );
  }
}
