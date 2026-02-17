import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/model.dart';



class ApiService {
  Future<List<Product>> fetchProducts() async {
    final res =
    await http.get(Uri.parse('https://fakestoreapi.com/products'));

    if (res.statusCode != 200) {
      throw Exception("Network error");
    }

    final data = jsonDecode(res.body);
    return data.map<Product>((e) => Product.fromJson(e)).toList();
  }
}
