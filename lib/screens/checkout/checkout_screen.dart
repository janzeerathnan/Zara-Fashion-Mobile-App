import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/cart.dart';
import '../../models/user.dart';
import '../../providers/app_provider.dart';
import '../../utils/theme.dart';
import '../profile/address_screen.dart';
import 'payment_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedPaymentMethod = 'Master Card';
  String? _selectedAddressId;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<AppProvider>(context, listen: false);
    final addresses = provider.authService.currentUser?.addresses ?? [];

    if (addresses.isNotEmpty) {
      _selectedAddressId = addresses
          .firstWhere((a) => a.isDefault, orElse: () => addresses.first)
          .id;
    }
  }

  Future<void> _placeOrder() async {
    if (_selectedAddressId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a delivery address'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    final provider = Provider.of<AppProvider>(context, listen: false);
    final address = provider.authService.currentUser!.addresses.firstWhere(
      (a) => a.id == _selectedAddressId,
    );

    await provider.placeOrder(
      paymentMethod: _selectedPaymentMethod,
      shippingAddress: address.fullAddress,
    );

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const PaymentSuccessScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final cartItems = provider.cartService.cartItems;
    final user = provider.authService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Review'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order items
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return _OrderItemCard(item: item);
                    },
                  ),

                  const SizedBox(height: 24),

                  // Promo code
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Promo code',
                            filled: true,
                            fillColor: Colors.grey[100],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                        ),
                        child: const Text('Apply'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Price breakdown
                  _PriceRow(
                    label: 'Subtotal',
                    value:
                        'LKR ${provider.cartService.subtotal.toStringAsFixed(2)}',
                  ),
                  _PriceRow(
                    label: 'Shipping Fee',
                    value:
                        'LKR ${provider.cartService.shippingFee.toStringAsFixed(2)}',
                  ),
                  _PriceRow(
                    label: 'Tax Fee',
                    value:
                        'LKR ${provider.cartService.taxFee.toStringAsFixed(2)}',
                  ),
                  const Divider(height: 24),
                  _PriceRow(
                    label: 'Order Total',
                    value:
                        'LKR ${provider.cartService.total.toStringAsFixed(2)}',
                    isTotal: true,
                  ),

                  const SizedBox(height: 24),

                  // Payment Method
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Payment Method',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          _showPaymentMethodSheet(context);
                        },
                        child: const Text('Change'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  _PaymentMethodCard(
                    icon: Icons.credit_card,
                    name: _selectedPaymentMethod,
                  ),

                  const SizedBox(height: 24),

                  // Shipping Address
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Shipping Address',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          _showAddressSheet(context);
                        },
                        child: const Text('Change'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  if (_selectedAddressId != null && user != null)
                    _AddressCard(
                      address: user.addresses.firstWhere(
                        (a) => a.id == _selectedAddressId,
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Expanded(child: Text('No address selected')),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const AddressScreen(),
                                ),
                              );
                            },
                            child: const Text('Add Address'),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Checkout button
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _placeOrder,
                  child: Text(
                    'Checkout LKR ${provider.cartService.total.toStringAsFixed(2)}',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPaymentMethodSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Payment Method',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _PaymentOption(
                icon: Icons.money,
                name: 'Cash on delivery',
                onTap: () {
                  setState(() => _selectedPaymentMethod = 'Cash on delivery');
                  Navigator.pop(context);
                },
              ),
              _PaymentOption(
                icon: Icons.credit_card,
                name: 'VISA',
                onTap: () {
                  setState(() => _selectedPaymentMethod = 'VISA');
                  Navigator.pop(context);
                },
              ),
              _PaymentOption(
                icon: Icons.credit_card,
                name: 'Master Card',
                onTap: () {
                  setState(() => _selectedPaymentMethod = 'Master Card');
                  Navigator.pop(context);
                },
              ),
              _PaymentOption(
                icon: Icons.paypal,
                name: 'Paypal',
                onTap: () {
                  setState(() => _selectedPaymentMethod = 'Paypal');
                  Navigator.pop(context);
                },
              ),
              _PaymentOption(
                icon: Icons.account_balance_wallet,
                name: 'Easypaise',
                onTap: () {
                  setState(() => _selectedPaymentMethod = 'Easypaise');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddressSheet(BuildContext context) {
    final provider = Provider.of<AppProvider>(context, listen: false);
    final addresses = provider.authService.currentUser?.addresses ?? [];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select Address',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...addresses.map((address) {
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(address.name),
                  subtitle: Text(address.fullAddress),
                  trailing: _selectedAddressId == address.id
                      ? const Icon(
                          Icons.check_circle,
                          color: AppTheme.primaryColor,
                        )
                      : null,
                  onTap: () {
                    setState(() => _selectedAddressId = address.id);
                    Navigator.pop(context);
                  },
                );
              }),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddressScreen()),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add new address'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _OrderItemCard extends StatelessWidget {
  final CartItem item;

  const _OrderItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.shopping_bag, color: Colors.grey[400]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${item.product.brand} | ${item.selectedColor ?? ''} ${item.selectedStorage ?? ''}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'LKR ${item.totalPrice.toInt()}',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _PriceRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? AppTheme.textPrimary : AppTheme.textSecondary,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  final IconData icon;
  final String name;

  const _PaymentMethodCard({required this.icon, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryColor),
          const SizedBox(width: 12),
          Text(
            name,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final IconData icon;
  final String name;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.icon,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(name),
      onTap: onTap,
    );
  }
}

class _AddressCard extends StatelessWidget {
  final Address address;

  const _AddressCard({required this.address});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primaryColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                address.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (address.isDefault) ...[
                const SizedBox(width: 8),
                const Icon(
                  Icons.check_circle,
                  size: 16,
                  color: AppTheme.primaryColor,
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(address.phoneNumber, style: const TextStyle(fontSize: 13)),
          const SizedBox(height: 4),
          Text(
            address.fullAddress,
            style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}
