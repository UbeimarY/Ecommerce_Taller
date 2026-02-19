import 'package:ecommerse_taller/models/cart.dart';
import 'package:ecommerse_taller/screens/checkout_screen.dart';
import 'package:ecommerse_taller/screens/home_screen.dart';
import 'package:ecommerse_taller/screens/product_detail_screen.dart';
import 'package:ecommerse_taller/state/cart_provider.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = CartModel();
    return CartProvider(
      cart: cart,
      child: MaterialApp(
        title: 'E-Commerce',
        theme: _buildTheme(),
        initialRoute: '/',
        routes: {
          '/': (_) => const HomeScreen(),
          '/detail': (_) => const ProductDetailScreen(),
          '/checkout': (_) => const CheckoutScreen(),
        },
      ),
    );
  }
}

ThemeData _buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: Colors.indigo);
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    appBarTheme: const AppBarTheme(centerTitle: true),
    cardTheme: CardThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 2,
      clipBehavior: Clip.antiAlias,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
