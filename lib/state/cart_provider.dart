import 'package:ecommerse_taller/models/cart.dart';
import 'package:flutter/widgets.dart';

class CartProvider extends InheritedNotifier<CartModel> {
  const CartProvider({
    super.key,
    required CartModel cart,
    required Widget child,
  }) : super(notifier: cart, child: child);

  static CartModel of(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<CartProvider>();
    assert(provider != null, 'CartProvider not found in widget tree.');
    return provider!.notifier!;
  }

  @override
  bool updateShouldNotify(covariant InheritedNotifier<CartModel> oldWidget) {
    return oldWidget.notifier != notifier;
  }
}

