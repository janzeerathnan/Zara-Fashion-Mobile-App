import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/auth_service.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';

class AppProvider with ChangeNotifier {
  final AuthService authService = AuthService();
  final CartService cartService = CartService();
  final OrderService orderService = OrderService();
  final WishlistService wishlistService = WishlistService();

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  Future<void> initialize() async {
    await authService.init();
    await cartService.init();
    await orderService.init();
    await wishlistService.init();
    _isInitialized = true;
    notifyListeners();
  }

  // Auth related
  bool get isLoggedIn => authService.isLoggedIn;

  Future<bool> signIn(String email, String password) async {
    final result = await authService.signIn(email, password);
    notifyListeners();
    return result;
  }

  Future<bool> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    final result = await authService.signUp(
      firstName: firstName,
      lastName: lastName,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );
    notifyListeners();
    return result;
  }

  Future<void> logout() async {
    await authService.logout();
    await cartService.clearCart();
    notifyListeners();
  }

  // Cart related
  Future<void> addToCart({
    required Product product,
    int quantity = 1,
    String? selectedColor,
    String? selectedStorage,
  }) async {
    await cartService.addItem(
      product: product,
      quantity: quantity,
      selectedColor: selectedColor,
      selectedStorage: selectedStorage,
    );
    notifyListeners();
  }

  Future<void> updateCartQuantity(String itemId, int quantity) async {
    await cartService.updateQuantity(itemId, quantity);
    notifyListeners();
  }

  Future<void> removeFromCart(String itemId) async {
    await cartService.removeItem(itemId);
    notifyListeners();
  }

  // Wishlist related
  Future<void> toggleWishlist(Product product) async {
    await wishlistService.toggleWishlist(product);
    notifyListeners();
  }

  bool isInWishlist(String productId) {
    return wishlistService.isInWishlist(productId);
  }

  // Order related
  Future<void> placeOrder({
    required String paymentMethod,
    required String shippingAddress,
  }) async {
    if (authService.currentUser == null) return;

    await orderService.placeOrder(
      userId: authService.currentUser!.id,
      items: cartService.cartItems,
      subtotal: cartService.subtotal,
      shippingFee: cartService.shippingFee,
      taxFee: cartService.taxFee,
      paymentMethod: paymentMethod,
      shippingAddress: shippingAddress,
    );

    await cartService.clearCart();
    notifyListeners();
  }

  // Public method so UI widgets can trigger a rebuild after
  // direct authService mutations (e.g. add/edit/delete address).
  void refresh() => notifyListeners();
}
