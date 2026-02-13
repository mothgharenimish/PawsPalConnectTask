import 'package:flutter/material.dart';
import 'package:flutterappstore/model/productmodel.dart';

class CartViewModel extends ChangeNotifier {
  final Map<int, int> _items = {};
  final Map<int, ProductData> _products = {};

  void addToCart(ProductData product) {
    _items[product.id] = (_items[product.id] ?? 0) + 1;
    _products[product.id] = product;
    notifyListeners();
  }

  void removeFromCart(int id) {
    _items.remove(id);
    _products.remove(id);
    notifyListeners();
  }

  void increase(int id) {
    _items[id] = _items[id]! + 1;
    notifyListeners();
  }

  void decrease(int id) {
    if (_items[id]! > 1) {
      _items[id] = _items[id]! - 1;
    }
    notifyListeners();
  }

  double get total => _items.entries.fold(
      0, (sum, e) => sum + (_products[e.key]!.price * e.value));

  Map<int, int> get items => _items;
  Map<int, ProductData> get products => _products;
}
