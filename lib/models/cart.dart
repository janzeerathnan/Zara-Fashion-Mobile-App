import 'product.dart';

class CartItem {
  final String id;
  final Product product;
  final int quantity;
  final String? selectedColor;
  final String? selectedStorage;

  CartItem({
    required this.id,
    required this.product,
    required this.quantity,
    this.selectedColor,
    this.selectedStorage,
  });

  double get totalPrice => product.effectivePrice * quantity;

  Map<String, dynamic> toJson() => {
        'id': id,
        'product': product.toJson(),
        'quantity': quantity,
        'selectedColor': selectedColor,
        'selectedStorage': selectedStorage,
      };

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        id: json['id'],
        product: Product.fromJson(json['product']),
        quantity: json['quantity'],
        selectedColor: json['selectedColor'],
        selectedStorage: json['selectedStorage'],
      );

  CartItem copyWith({
    String? id,
    Product? product,
    int? quantity,
    String? selectedColor,
    String? selectedStorage,
  }) {
    return CartItem(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedStorage: selectedStorage ?? this.selectedStorage,
    );
  }
}

class Order {
  final String id;
  final String userId;
  final List<CartItem> items;
  final double subtotal;
  final double shippingFee;
  final double taxFee;
  final double total;
  final String paymentMethod;
  final String shippingAddress;
  final String status; // Processing, Shipped, Delivered
  final DateTime orderDate;
  final String orderNumber;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.taxFee,
    required this.total,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.status,
    required this.orderDate,
    required this.orderNumber,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'items': items.map((i) => i.toJson()).toList(),
        'subtotal': subtotal,
        'shippingFee': shippingFee,
        'taxFee': taxFee,
        'total': total,
        'paymentMethod': paymentMethod,
        'shippingAddress': shippingAddress,
        'status': status,
        'orderDate': orderDate.toIso8601String(),
        'orderNumber': orderNumber,
      };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json['id'],
        userId: json['userId'],
        items: (json['items'] as List).map((i) => CartItem.fromJson(i)).toList(),
        subtotal: (json['subtotal'] as num).toDouble(),
        shippingFee: (json['shippingFee'] as num).toDouble(),
        taxFee: (json['taxFee'] as num).toDouble(),
        total: (json['total'] as num).toDouble(),
        paymentMethod: json['paymentMethod'],
        shippingAddress: json['shippingAddress'],
        status: json['status'],
        orderDate: DateTime.parse(json['orderDate']),
        orderNumber: json['orderNumber'],
      );
}