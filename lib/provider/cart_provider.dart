import 'package:flutter/material.dart';
import '../storage/local_storage.dart';

class CartProvider extends ChangeNotifier {
  final storage = LocalStorage();

  Map<int, int> cart = {};

  Future<void> init() async {
    cart = await storage.loadCart();
    notifyListeners();
  }

  void add(int id) {
    cart[id] = (cart[id] ?? 0) + 1;
    storage.saveCart(cart);
    notifyListeners();
  }

  void remove(int id) {
    if (!cart.containsKey(id)) return;

    if (cart[id]! > 1) {
      cart[id] = cart[id]! - 1;
    } else {
      cart.remove(id);
    }

    storage.saveCart(cart);
    notifyListeners();
  }

  int get totalItems =>
      cart.values.fold(0, (a, b) => a + b);

  int get uniqueItems => cart.length;
}
