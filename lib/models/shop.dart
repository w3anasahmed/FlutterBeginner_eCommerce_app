import 'package:e_commerce_app/models/product.dart';
import 'package:flutter/material.dart';

class Shop extends ChangeNotifier {

  //product list
  final List<Product> _shop = [
    Product(
      name: 'Elegant Leather Bag',
      description:
          'Premium quality leather bag with multiple compartments, perfect for everyday use and travel.',
      price: 29.99,
      imagePath: 'assets/bag.png',
    ),
    Product(
      name: 'Mountain Bicycle',
      description:
          'High-performance mountain bike with 21-speed gears, ideal for off-road adventures and fitness.',
      price: 49.99,
      imagePath: 'assets/cycle.png',
    ),
    Product(
      name: 'Classic Cotton Shirt',
      description:
          'Comfortable 100% cotton shirt available in multiple colors. Great for casual wear and styling.',
      price: 19.99,
      imagePath: 'assets/shirt.png',
    ),
    Product(
      name: 'Sporty Running Shoes',
      description:
          'Lightweight running shoes with cushioned sole technology, perfect for workouts and daily wear.',
      price: 39.99,
      imagePath: 'assets/shoes.png',
    ),
  ];
  // cart list
  final List<Product> _cart = [];

  //getters
  List<Product> get shop => _shop;
  List<Product> get cart => _cart;

  //add to cart
  void addToCart(Product product) {
    _cart.add(product);
    notifyListeners();
  }

  //remove from cart
  void removeFromCart(Product product) {
    _cart.remove(product);
    notifyListeners();
  }
}
