import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/product_list_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/admin_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        theme: _isDarkMode
            ? ThemeData.dark().copyWith(
                appBarTheme: AppBarTheme(backgroundColor: Colors.green),
              )
            : ThemeData.light().copyWith(
                appBarTheme: AppBarTheme(backgroundColor: Colors.green),
              ),
        home: MyHomePage(toggleTheme: _toggleTheme, isDarkMode: _isDarkMode),
        routes: {
          '/cart': (ctx) => CartScreen(),
          '/checkout': (ctx) => CheckoutScreen(),
          '/admin': (ctx) => AdminScreen(),
        },
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const MyHomePage({
    Key? key,
    required this.toggleTheme,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping Cart'),
        actions: [
          IconButton(
            icon: Icon(Icons.admin_panel_settings),
            onPressed: () => Navigator.pushNamed(context, '/admin'),
          ),
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: toggleTheme,
          ),
        ],
      ),
      body: ProductListScreen(),
    );
  }
}