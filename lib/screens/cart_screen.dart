import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Your Cart')),
      body: cart.items.isEmpty
          ? Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (ctx, i) => AnimatedSlide(
                      offset: Offset(0, 0),
                      duration: Duration(milliseconds: 300),
                      child: Card(
                        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          leading: Image.network(cart.items[i].product.imageUrl, width: 50, height: 50),
                          title: Text(cart.items[i].product.name),
                          subtitle: Text('${cart.items[i].product.category} - \$${cart.items[i].product.price.toStringAsFixed(2)} each'),
                          trailing: Container(
                            width: 120,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                IconButton(
                                  icon: Icon(Icons.remove, size: 24),
                                  onPressed: () {
                                    debugPrint('Minus pressed for ${cart.items[i].product.name}');
                                    cart.updateQuantity(cart.items[i].product.id, cart.items[i].quantity - 1);
                                  },
                                ),
                                Text('${cart.items[i].quantity}'),
                                IconButton(
                                  icon: Icon(Icons.add, size: 24),
                                  onPressed: () {
                                    debugPrint('Plus pressed for ${cart.items[i].product.name}');
                                    cart.updateQuantity(cart.items[i].product.id, cart.items[i].quantity + 1);
                                  },
                                ),
                                IconButton(
                                  icon: Icon(Icons.delete, color: Colors.red, size: 24),
                                  onPressed: () {
                                    debugPrint('Delete pressed for ${cart.items[i].product.name}');
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext dialogContext) {
                                        return AlertDialog(
                                          title: Text('Confirm Delete'),
                                          content: Text('Are you sure you want to remove ${cart.items[i].product.name}?'),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.of(dialogContext).pop(),
                                              child: Text('No'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                cart.removeProduct(cart.items[i].product.id);
                                                Navigator.of(dialogContext).pop();
                                              },
                                              child: Text('Yes'),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('\$${cart.totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/checkout'),
                        child: Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}