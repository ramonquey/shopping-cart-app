import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class AdminScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Stock'),
        backgroundColor: Colors.blue, // Different color to distinguish admin
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Product Stock Management',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cart.products.length,
              itemBuilder: (ctx, i) => Card(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: Image.network(cart.products[i].imageUrl, width: 50, height: 50),
                  title: Text(
                    cart.products[i].name,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Category: ${cart.products[i].category}'),
                      Text(
                        'Current Stock: ${cart.products[i].stock}',
                        style: TextStyle(
                          color: cart.products[i].stock == 0 
                            ? Colors.red 
                            : cart.products[i].stock <= 3 
                              ? Colors.orange 
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Price: \$${cart.products[i].price.toStringAsFixed(2)}'),
                    ],
                  ),
                  trailing: Container(
                    width: 120,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Decrease stock button
                        CircleAvatar(
                          backgroundColor: Colors.red,
                          radius: 18,
                          child: IconButton(
                            icon: Icon(Icons.remove, size: 16, color: Colors.white),
                            onPressed: () {
                              if (cart.products[i].stock > 0) {
                                cart.restockProduct(cart.products[i].id, -1);
                              }
                            },
                          ),
                        ),
                        // Increase stock button
                        CircleAvatar(
                          backgroundColor: Colors.green,
                          radius: 18,
                          child: IconButton(
                            icon: Icon(Icons.add, size: 16, color: Colors.white),
                            onPressed: () {
                              cart.restockProduct(cart.products[i].id, 5);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Column(
              children: [
                Text(
                  'Quick Actions',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      icon: Icon(Icons.add),
                      label: Text('Restock All'),
                      onPressed: () {
                        for (var product in cart.products) {
                          cart.restockProduct(product.id, 10);
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('All products restocked by 10 units')),
                        );
                      },
                    ),
                    ElevatedButton.icon(
                      icon: Icon(Icons.refresh),
                      label: Text('Reset Stocks'),
                      onPressed: () {
                        // Reset to initial stock values
                        cart.products[0].stock = 5;  // Apple
                        cart.products[1].stock = 3;  // Banana
                        cart.products[2].stock = 10; // Orange
                        cart.products[3].stock = 2;  // Carrot
                        cart.products[4].stock = 0;  // Broccoli
                        cart.notifyListeners();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Stocks reset to initial values')),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}