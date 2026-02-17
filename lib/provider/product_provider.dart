import 'package:flutter/material.dart';
import '../api/Api_service.dart';
import '../model/model.dart';

class ProductProvider extends ChangeNotifier {
  final api = ApiService();

  bool loading = false;
  String? error;
  List<Product> products = [];

  Future<void> loadProducts() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      products = await api.fetchProducts();
      if (products.isEmpty) error = "No products found";
    } catch (e) {
      error = e.toString();
    }

    loading = false;
    notifyListeners();
  }
}
