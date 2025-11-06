import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/models/product.dart';
import 'package:flutter_app/providers/cart_provider.dart';

void main() {
  late CartProvider cart;
  late Product product1;
  late Product product2;

  setUp(() {
    cart = CartProvider();
    product1 = Product(
      id: '1',
      name: 'Test Product 1',
      price: 1.0,
      imageUrl: 'https://via.placeholder.com/150',
      category: 'Test',
      stock: 10,
    );
    product2 = Product(
      id: '2',
      name: 'Test Product 2',
      price: 0.5,
      imageUrl: 'https://via.placeholder.com/150',
      category: 'Test',
      stock: 5,
    );
  });

  test('Reduce stock on checkout', () {
    cart.addProduct(cart.products[0]);  // Apple, stock 5
    cart.updateQuantity('1', 2);  // Quantity 2
    cart.reduceStock();
    expect(cart.products[0].stock, 3);  // 5 - 2 = 3
  });

  test('Add product to cart', () {
    cart.addProduct(product1);
    expect(cart.itemCount, 1);
    expect(cart.totalPrice, 1.0);
  });

  test('Update quantity', () {
    cart.addProduct(product1);
    cart.updateQuantity('1', 3);
    expect(cart.itemCount, 3);
    expect(cart.totalPrice, 3.0);
  });

  test('Remove product', () {
    cart.addProduct(product1);
    cart.removeProduct('1');
    expect(cart.itemCount, 0);
    expect(cart.totalPrice, 0.0);
  });

  test('Calculate total price with multiple items', () {
    cart.addProduct(product1);
    cart.addProduct(product2);
    cart.updateQuantity('2', 2);
    expect(cart.totalPrice, 2.0); // 1.0 + (0.5 * 2) = 2.0
  });

  test('Cannot add out of stock product', () {
    Product outOfStockProduct = Product(
      id: '3',
      name: 'Out of Stock',
      price: 2.0,
      imageUrl: 'https://via.placeholder.com/150',
      category: 'Test',
      stock: 0,
    );
    
    cart.addProduct(outOfStockProduct);
    expect(cart.itemCount, 0);
  });

  test('Cannot update quantity beyond stock', () {
    cart.addProduct(product1); // stock: 10
    cart.updateQuantity('1', 15); // Try to set quantity to 15
    expect(cart.items[0].quantity, 1); // Should remain at 1
  });

  test('Clear cart after checkout', () {
    cart.addProduct(product1);
    cart.addProduct(product2);
    cart.reduceStock();
    cart.clearCart();
    expect(cart.itemCount, 0);
    expect(cart.items.isEmpty, true);
  });
}