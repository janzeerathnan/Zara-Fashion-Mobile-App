import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../data/app_data.dart';

class AuthService {
  static const String _userKey = 'current_user';
  static const String _isLoggedInKey = 'is_logged_in';

  User? _currentUser;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  // Initialize - check if user is already logged in
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;

    if (isLoggedIn) {
      final userJson = prefs.getString(_userKey);
      if (userJson != null) {
        _currentUser = User.fromJson(jsonDecode(userJson));
      }
    }
  }

  // Sign In
  Future<bool> signIn(String email, String password) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Check credentials against mock data
    final userRecord = AppData.users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );

    if (userRecord.isEmpty) {
      return false;
    }

    _currentUser = User.fromJson(userRecord['userData']);
    await _saveUser();
    return true;
  }

  // Sign Up
  Future<bool> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Check if email already exists
    final exists = AppData.users.any((u) => u['email'] == email);
    if (exists) {
      return false;
    }

    // Create new user
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      firstName: firstName,
      lastName: lastName,
      email: email,
      phoneNumber: phoneNumber,
      gender: 'Male',
    );

    // Add to mock database
    AppData.users.add({
      'email': email,
      'password': password,
      'userData': newUser.toJson(),
    });

    _currentUser = newUser;
    await _saveUser();
    return true;
  }

  // Update User Profile
  Future<void> updateUser(User user) async {
    _currentUser = user;
    await _saveUser();

    // Update in mock database
    final index = AppData.users.indexWhere((u) => u['email'] == user.email);
    if (index != -1) {
      AppData.users[index]['userData'] = user.toJson();
    }
  }

  // Add Address
  Future<void> addAddress(Address address) async {
    if (_currentUser == null) return;

    final addresses = List<Address>.from(_currentUser!.addresses);
    
    // If this is set as default, remove default from others
    if (address.isDefault) {
      for (var i = 0; i < addresses.length; i++) {
        addresses[i] = Address(
          id: addresses[i].id,
          name: addresses[i].name,
          phoneNumber: addresses[i].phoneNumber,
          street: addresses[i].street,
          city: addresses[i].city,
          state: addresses[i].state,
          postalCode: addresses[i].postalCode,
          country: addresses[i].country,
          isDefault: false,
        );
      }
    }
    
    addresses.add(address);
    await updateUser(_currentUser!.copyWith(addresses: addresses));
  }

  // Update Address
  Future<void> updateAddress(Address address) async {
    if (_currentUser == null) return;

    final addresses = List<Address>.from(_currentUser!.addresses);
    final index = addresses.indexWhere((a) => a.id == address.id);

    if (index != -1) {
      // If setting as default, remove default from others
      if (address.isDefault) {
        for (var i = 0; i < addresses.length; i++) {
          if (i != index) {
            addresses[i] = Address(
              id: addresses[i].id,
              name: addresses[i].name,
              phoneNumber: addresses[i].phoneNumber,
              street: addresses[i].street,
              city: addresses[i].city,
              state: addresses[i].state,
              postalCode: addresses[i].postalCode,
              country: addresses[i].country,
              isDefault: false,
            );
          }
        }
      }
      
      addresses[index] = address;
      await updateUser(_currentUser!.copyWith(addresses: addresses));
    }
  }

  // Delete Address
  Future<void> deleteAddress(String addressId) async {
    if (_currentUser == null) return;

    final addresses = List<Address>.from(_currentUser!.addresses);
    addresses.removeWhere((a) => a.id == addressId);
    await updateUser(_currentUser!.copyWith(addresses: addresses));
  }

  // Logout
  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.setBool(_isLoggedInKey, false);
  }

  // Private helper to save user
  Future<void> _saveUser() async {
    final prefs = await SharedPreferences.getInstance();
    if (_currentUser != null) {
      await prefs.setString(_userKey, jsonEncode(_currentUser!.toJson()));
      await prefs.setBool(_isLoggedInKey, true);
    }
  }

  // Reset Password (mock)
  Future<bool> resetPassword(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    return AppData.users.any((u) => u['email'] == email);
  }
}