import 'package:flutter/foundation.dart';

class CartProvider with ChangeNotifier {
  final Map<String, int> _cartItems = {};

  Map<String, int> get cartItems => _cartItems;

  int get itemCount {
    return _cartItems.values.fold(0, (value, element) => value + element);
  }

  double get totalPrice {
    // This will be implemented with actual item prices
    return _cartItems.values.fold(0, (value, element) => value + element) * 10.0;
  }

  void addItem(String itemId) {
    if (_cartItems.containsKey(itemId)) {
      _cartItems[itemId] = _cartItems[itemId]! + 1;
    } else {
      _cartItems[itemId] = 1;
    }
    notifyListeners();
  }

  void removeItem(String itemId) {
    if (_cartItems.containsKey(itemId)) {
      if (_cartItems[itemId] == 1) {
        _cartItems.remove(itemId);
      } else {
        _cartItems[itemId] = _cartItems[itemId]! - 1;
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}