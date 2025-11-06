import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductListScreen extends StatefulWidget {
  @override
  _ProductListScreenState createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> categories = ['All', 'Fruits', 'Vegetables'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Product> _getFilteredProducts(CartProvider cart) {
    if (_tabController.index == 0) return cart.products;
    return cart.products.where((p) => p.category == categories[_tabController.index]).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Products'),
        bottom: TabBar(
          controller: _tabController,
          tabs: categories.map((cat) => Tab(text: cat)).toList(),
          onTap: (index) => setState(() {}),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () => Navigator.pushNamed(context, '/cart'),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                  child: Text(
                    '${cart.itemCount}',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _getFilteredProducts(cart).length,
        itemBuilder: (ctx, i) {
          final product = _getFilteredProducts(cart)[i];
          final isLowStock = product.stock <= 3;
          final isOutOfStock = product.stock <= 0;
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              side: BorderSide(color: isLowStock ? Colors.red : Colors.transparent, width: 2),
            ),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                child: Image.network(
                  product.imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.error, color: Colors.red);
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                ),
              ),
              title: Text(product.name, style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${product.category} - \$${product.price.toStringAsFixed(2)} - Stock: ${product.stock}'),
                  if (isLowStock && !isOutOfStock) Text('Low Stock!', style: TextStyle(color: Colors.red)),
                  if (isOutOfStock) Text('Out of Stock', style: TextStyle(color: Colors.red)),
                ],
              ),
              trailing: ElevatedButton(
                onPressed: isOutOfStock
                    ? null
                    : () {
                        cart.addProduct(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.name} added to cart!'),
                            duration: Duration(seconds: 2),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () => cart.removeProduct(product.id),
                            ),
                          ),
                        );
                      },
                child: Text(isOutOfStock ? 'Out of Stock' : 'Add'),
              ),
            ),
          );
        },
      ),
    );
  }
}