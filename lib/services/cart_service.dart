import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart.dart';
import '../models/product.dart';

class CartService {
  static const String _cartKey = 'shopping_cart';

  List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;
  int get itemCount => _cartItems.length;
  
  double get subtotal {
    return _cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  }

  double get shippingFee => subtotal > 0 ? 32.0 : 0.0;
  double get taxFee => subtotal > 0 ? 9.0 : 0.0;
  double get total => subtotal + shippingFee + taxFee;

  // Initialize - load cart from storage
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString(_cartKey);

    if (cartJson != null) {
      final List<dynamic> decoded = jsonDecode(cartJson);
      _cartItems = decoded.map((item) => CartItem.fromJson(item)).toList();
    }
  }

  // Add item to cart
  Future<void> addItem({
    required Product product,
    int quantity = 1,
    String? selectedColor,
    String? selectedStorage,
  }) async {
    // Check if item already exists
    final existingIndex = _cartItems.indexWhere((item) =>
        item.product.id == product.id &&
        item.selectedColor == selectedColor &&
        item.selectedStorage == selectedStorage);

    if (existingIndex != -1) {
      // Update quantity
      _cartItems[existingIndex] = _cartItems[existingIndex].copyWith(
        quantity: _cartItems[existingIndex].quantity + quantity,
      );
    } else {
      // Add new item
      _cartItems.add(CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        product: product,
        quantity: quantity,
        selectedColor: selectedColor,
        selectedStorage: selectedStorage,
      ));
    }

    await _saveCart();
  }

  // Update item quantity
  Future<void> updateQuantity(String itemId, int newQuantity) async {
    if (newQuantity <= 0) {
      await removeItem(itemId);
      return;
    }

    final index = _cartItems.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      _cartItems[index] = _cartItems[index].copyWith(quantity: newQuantity);
      await _saveCart();
    }
  }

  // Remove item from cart
  Future<void> removeItem(String itemId) async {
    _cartItems.removeWhere((item) => item.id == itemId);
    await _saveCart();
  }

  // Clear cart
  Future<void> clearCart() async {
    _cartItems.clear();
    await _saveCart();
  }

  // Check if product is in cart
  bool isInCart(String productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }

  // Get item quantity in cart
  int getItemQuantity(String productId) {
    final item = _cartItems.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => CartItem(
        id: '',
        product: Product(
          id: '',
          name: '',
          description: '',
          brand: '',
          category: '',
          subCategory: '',
          price: 0,
          images: [],
          stock: 0,
        ),
        quantity: 0,
      ),
    );
    return item.quantity;
  }

  // Private helper to save cart
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = jsonEncode(_cartItems.map((item) => item.toJson()).toList());
    await prefs.setString(_cartKey, cartJson);
  }
}