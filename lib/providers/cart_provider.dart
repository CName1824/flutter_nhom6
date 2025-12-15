import 'package:flutter/material.dart';
import 'package:flutter_nhom6_bai1/models/cart_item.dart';
import 'package:flutter_nhom6_bai1/model/product.dart';

class CartProvider extends ChangeNotifier {
  static final CartProvider _instance = CartProvider._internal();

  factory CartProvider() {
    return _instance;
  }

  CartProvider._internal();

  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  // Thêm sản phẩm vào giỏ
  void addToCart(Product product, {int quantity = 1}) {
    final existingIndex = _cartItems.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _cartItems.add(CartItem(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  // Xóa sản phẩm khỏi giỏ
  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  // Cập nhật số lượng sản phẩm
  void updateQuantity(int productId, int newQuantity) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (newQuantity > 0) {
        _cartItems[index].quantity = newQuantity;
      } else {
        removeFromCart(productId);
      }
      notifyListeners();
    }
  }

  // Xóa tất cả sản phẩm khỏi giỏ
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}

final cartProvider = CartProvider();
