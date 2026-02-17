import 'package:ecommerce_mini_app/screen/product_list_screen.dart';
import 'package:ecommerce_mini_app/provider/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/cart_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final cart = CartProvider();
  await cart.init();

  runApp(App(cart: cart));
}

class App extends StatelessWidget {
  final CartProvider cart;

  const App({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider.value(value: cart),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const ProductListScreen(),
      ),
    );
  }
}
