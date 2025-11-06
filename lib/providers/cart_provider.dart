import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];
  List<Product> _products = [
  Product(
    id: '1', 
    name: 'Apple', 
    price: 1.2, 
    imageUrl: 'https://images.unsplash.com/photo-1568702846914-96b305d2aaeb?w=400&h=400&fit=crop', 
    category: 'Fruits', 
    stock: 8
  ),
  Product(
    id: '2', 
    name: 'Banana', 
    price: 0.8, 
    imageUrl: 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=400&h=400&fit=crop', 
    category: 'Fruits', 
    stock: 12
  ),
  Product(
    id: '3', 
    name: 'Orange', 
    price: 1.5, 
    imageUrl: 'https://images.unsplash.com/photo-1547514701-42782101795e?w=400&h=400&fit=crop', 
    category: 'Fruits', 
    stock: 6
  ),
  Product(
    id: '4', 
    name: 'Strawberry', 
    price: 3.0, 
    imageUrl: 'https://images.unsplash.com/photo-1464454709131-ffd692591ee5?w=400&h=400&fit=crop', 
    category: 'Fruits', 
    stock: 15
  ),
  Product(
    id: '5', 
    name: 'Carrot', 
    price: 0.5, 
    imageUrl: 'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=400&h=400&fit=crop', 
    category: 'Vegetables', 
    stock: 20
  ),
  Product(
    id: '6', 
    name: 'Broccoli', 
    price: 2.0, 
    imageUrl: 'https://images.unsplash.com/photo-1459411552884-841db9b3cc2a?w=400&h=400&fit=crop', 
    category: 'Vegetables', 
    stock: 7
  ),
  Product(
    id: '7', 
    name: 'Tomato', 
    price: 1.0, 
    imageUrl: 'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=400&h=400&fit=crop', 
    category: 'Vegetables', 
    stock: 10
  ),
  Product(
    id: '8', 
    name: 'Potato', 
    price: 0.3, 
    imageUrl: 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=400&h=400&fit=crop', 
    category: 'Vegetables', 
    stock: 25
  ),
  Product(
    id: '9', 
    name: 'Grapes', 
    price: 2.5, 
    imageUrl: 'data:image/jpeg;base64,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', 
    category: 'Fruits', 
    stock: 9
  ),
  Product(
    id: '10', 
    name: 'Lemon', 
    price: 0.7, 
    imageUrl: 'https://images.unsplash.com/photo-1587496679742-bad502958fbf?w=400&h=400&fit=crop', 
    category: 'Fruits', 
    stock: 18
  ),
];

  List<CartItem> get items => _items;
  List<Product> get products => _products;

  // Add product to cart with stock validation
  void addProduct(Product product) {
    if (product.stock <= 0) {
      debugPrint('Out of stock: ${product.name}');
      return;
    }
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      if (_items[existingIndex].quantity < product.stock) {
        _items[existingIndex].quantity++;
      }
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  // Remove product from cart
  void removeProduct(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  // Update quantity with stock validation
  void updateQuantity(String productId, int quantity) {
    final itemIndex = _items.indexWhere((item) => item.product.id == productId);
    if (itemIndex >= 0) {
      final product = _items[itemIndex].product;
      if (quantity <= 0) {
        removeProduct(productId);
      } else if (quantity <= product.stock) {
        _items[itemIndex].quantity = quantity;
        notifyListeners();
      }
    }
  }

  // Calculate total price
  double get totalPrice {
    return _items.fold(0.0, (sum, item) => sum + (item.product.price * item.quantity));
  }

  // Get total item count
  int get itemCount {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  // ✅ DEDUCT STOCK ON CHECKOUT
  void reduceStock() {
    for (var item in _items) {
      final productIndex = _products.indexWhere((p) => p.id == item.product.id);
      if (productIndex >= 0) {
        _products[productIndex].stock -= item.quantity;
        debugPrint('Reduced stock for ${item.product.name} by ${item.quantity}. New stock: ${_products[productIndex].stock}');
      }
    }
    notifyListeners();
  }

// Add this method to your CartProvider class if not already there
void restockProduct(String productId, int quantity) {
  final productIndex = _products.indexWhere((p) => p.id == productId);
  if (productIndex >= 0) {
    _products[productIndex].stock += quantity;
    // Ensure stock doesn't go below 0
    if (_products[productIndex].stock < 0) {
      _products[productIndex].stock = 0;
    }
    notifyListeners();
    debugPrint('Restocked ${_products[productIndex].name} by $quantity. New stock: ${_products[productIndex].stock}');
  }
}

  // ✅ CHECK IF ANY ITEMS ARE OUT OF STOCK BEFORE CHECKOUT
  bool get hasOutOfStockItems {
    for (var item in _items) {
      final product = _products.firstWhere((p) => p.id == item.product.id);
      if (item.quantity > product.stock) {
        return true;
      }
    }
    return false;
  }

  // ✅ GET OUT OF STOCK ITEMS MESSAGE
  String get outOfStockMessage {
    List<String> outOfStockItems = [];
    for (var item in _items) {
      final product = _products.firstWhere((p) => p.id == item.product.id);
      if (item.quantity > product.stock) {
        outOfStockItems.add('${item.product.name} (available: ${product.stock}, requested: ${item.quantity})');
      }
    }
    return outOfStockItems.join(', ');
  }

  // Clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}