import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart.dart';
import '../models/product.dart';

class OrderService {
  static const String _ordersKey = 'user_orders';

  List<Order> _orders = [];

  List<Order> get orders => _orders;

  // Initialize - load orders from storage
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final ordersJson = prefs.getString(_ordersKey);

    if (ordersJson != null) {
      final List<dynamic> decoded = jsonDecode(ordersJson);
      _orders = decoded.map((order) => Order.fromJson(order)).toList();
    }
  }

  // Place order
  Future<Order> placeOrder({
    required String userId,
    required List<CartItem> items,
    required double subtotal,
    required double shippingFee,
    required double taxFee,
    required String paymentMethod,
    required String shippingAddress,
  }) async {
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      items: items,
      subtotal: subtotal,
      shippingFee: shippingFee,
      taxFee: taxFee,
      total: subtotal + shippingFee + taxFee,
      paymentMethod: paymentMethod,
      shippingAddress: shippingAddress,
      status: 'Processing',
      orderDate: DateTime.now(),
      orderNumber: 'GY${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
    );

    _orders.insert(0, order);
    await _saveOrders();
    return order;
  }

  // Get user orders
  List<Order> getUserOrders(String userId) {
    return _orders.where((order) => order.userId == userId).toList();
  }

  // Private helper to save orders
  Future<void> _saveOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final ordersJson = jsonEncode(_orders.map((order) => order.toJson()).toList());
    await prefs.setString(_ordersKey, ordersJson);
  }
}

class WishlistService {
  static const String _wishlistKey = 'user_wishlist';

  List<Product> _wishlistItems = [];

  List<Product> get wishlistItems => _wishlistItems;
  int get itemCount => _wishlistItems.length;

  // Initialize - load wishlist from storage
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final wishlistJson = prefs.getString(_wishlistKey);

    if (wishlistJson != null) {
      final List<dynamic> decoded = jsonDecode(wishlistJson);
      _wishlistItems = decoded.map((item) => Product.fromJson(item)).toList();
    }
  }

  // Toggle wishlist item
  Future<void> toggleWishlist(Product product) async {
    if (isInWishlist(product.id)) {
      _wishlistItems.removeWhere((item) => item.id == product.id);
    } else {
      _wishlistItems.add(product);
    }
    await _saveWishlist();
  }

  // Check if product is in wishlist
  bool isInWishlist(String productId) {
    return _wishlistItems.any((item) => item.id == productId);
  }

  // Remove from wishlist
  Future<void> removeFromWishlist(String productId) async {
    _wishlistItems.removeWhere((item) => item.id == productId);
    await _saveWishlist();
  }

  // Clear wishlist
  Future<void> clearWishlist() async {
    _wishlistItems.clear();
    await _saveWishlist();
  }

  // Private helper to save wishlist
  Future<void> _saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final wishlistJson = jsonEncode(_wishlistItems.map((item) => item.toJson()).toList());
    await prefs.setString(_wishlistKey, wishlistJson);
  }
}