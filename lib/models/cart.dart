import 'package:ecommerse_taller/models/product.dart';
import 'package:flutter/foundation.dart';

class CartLine {
  final Product product;
  int quantity;

  CartLine({required this.product, this.quantity = 1});

  double get lineTotal => product.price * quantity;
}

class CartModel extends ChangeNotifier {
  final Map<String, CartLine> _items = {};

  List<CartLine> get items => _items.values.toList(growable: false);

  int get totalItems => _items.values.fold(0, (sum, l) => sum + l.quantity);

  double get subtotal =>
      _items.values.fold(0.0, (sum, l) => sum + l.lineTotal);

  void add(Product product) {
    final existing = _items[product.id];
    if (existing == null) {
      _items[product.id] = CartLine(product: product, quantity: 1);
    } else {
      existing.quantity += 1;
    }
    notifyListeners();
  }

  void removeOne(String productId) {
    final existing = _items[productId];
    if (existing == null) return;
    if (existing.quantity <= 1) {
      _items.remove(productId);
    } else {
      existing.quantity -= 1;
    }
    notifyListeners();
  }

  void removeAll(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

