import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../providers/app_provider.dart';
import '../../utils/theme.dart';
import '../cart/cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;
  String? _selectedColor;
  String? _selectedStorage;
  double _currentPrice = 0;

  @override
  void initState() {
    super.initState();
    _currentPrice = widget.product.effectivePrice;
    // _currentStock is not updated into state as it's no longer used

    // Set default selections if variations exist
    if (widget.product.variations != null) {
      final colorVariations = widget.product.variations!
          .where((v) => v.type == 'color')
          .toList();
      final storageVariations = widget.product.variations!
          .where((v) => v.type == 'storage')
          .toList();

      if (colorVariations.isNotEmpty) {
        _selectedColor = colorVariations.first.value;
      }
      if (storageVariations.isNotEmpty) {
        _selectedStorage = storageVariations.first.value;
        _updatePrice();
      }
    }
  }

  void _updatePrice() {
    double price = widget.product.effectivePrice;

    if (_selectedStorage != null) {
      final storageVariation = widget.product.variations!.firstWhere(
        (v) => v.type == 'storage' && v.value == _selectedStorage,
      );
      if (storageVariation.priceAdjustment != null) {
        price += storageVariation.priceAdjustment!;
      }
    }

    setState(() {
      _currentPrice = price;
    });
  }

  void _addToCart() {
    final provider = Provider.of<AppProvider>(context, listen: false);

    provider.addToCart(
      product: widget.product,
      quantity: _quantity,
      selectedColor: _selectedColor,
      selectedStorage: _selectedStorage,
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CartScreen()),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Added to cart'),
        backgroundColor: AppTheme.successColor,
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'VIEW',
          textColor: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isInWishlist = provider.isInWishlist(widget.product.id);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isInWishlist ? Icons.favorite : Icons.favorite_border,
              color: isInWishlist ? AppTheme.errorColor : null,
            ),
            onPressed: () {
              provider.toggleWishlist(widget.product);
            },
          ),
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Image
                  Container(
                    height: 300,
                    width: double.infinity,
                    color: Colors.grey[100],
                    child: PageView.builder(
                      itemCount: widget.product.images.length,
                      itemBuilder: (context, index) {
                        return Image.asset(
                          widget.product.images[index],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Center(
                            child: Icon(
                              Icons.shopping_bag,
                              size: 120,
                              color: Colors.grey[400],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(AppConstants.paddingMedium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Discount badge
                        if (widget.product.hasDiscount)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.accentColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${widget.product.discountPercent}% OFF',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                        const SizedBox(height: 8),

                        // Price
                        Row(
                          children: [
                            if (widget.product.hasDiscount) ...[
                              Text(
                                'LKR ${widget.product.price.toInt()}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: AppTheme.textSecondary,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                              const SizedBox(width: 12),
                            ],
                            Text(
                              'LKR ${_currentPrice.toInt()}',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Product name
                        Text(
                          widget.product.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        // Stock status
                        Row(
                          children: [
                            Text(
                              'Stock: ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            Text(
                              widget.product.inStock
                                  ? 'In Stock'
                                  : 'Out of Stock',
                              style: TextStyle(
                                fontSize: 14,
                                color: widget.product.inStock
                                    ? AppTheme.successColor
                                    : AppTheme.errorColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        // Brand
                        Row(
                          children: [
                            Text(
                              widget.product.brand,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.verified,
                              size: 16,
                              color: AppTheme.primaryColor,
                            ),
                          ],
                        ),

                        // Color variations
                        if (widget.product.variations != null &&
                            widget.product.variations!.any(
                              (v) => v.type == 'color',
                            )) ...[
                          const SizedBox(height: 24),
                          const Text(
                            'Color',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _ColorVariations(
                            variations: widget.product.variations!
                                .where((v) => v.type == 'color')
                                .toList(),
                            selectedValue: _selectedColor,
                            onChanged: (value) {
                              setState(() {
                                _selectedColor = value;
                              });
                            },
                          ),
                        ],

                        // Storage variations
                        if (widget.product.variations != null &&
                            widget.product.variations!.any(
                              (v) => v.type == 'storage',
                            )) ...[
                          const SizedBox(height: 24),
                          const Text(
                            'Storage',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _StorageVariations(
                            variations: widget.product.variations!
                                .where((v) => v.type == 'storage')
                                .toList(),
                            selectedValue: _selectedStorage,
                            basePrice: widget.product.effectivePrice,
                            onChanged: (value) {
                              setState(() {
                                _selectedStorage = value;
                                _updatePrice();
                              });
                            },
                          ),
                        ],

                        const SizedBox(height: 24),

                        // Description
                        const Text(
                          'Description',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.product.description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppTheme.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom bar with quantity and add to cart
          Container(
            padding: const EdgeInsets.all(16),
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
              child: Row(
                children: [
                  // Quantity selector
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.borderColor),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove, size: 18),
                          onPressed: _quantity > 1
                              ? () {
                                  setState(() => _quantity--);
                                }
                              : null,
                        ),
                        Text(
                          '$_quantity',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add, size: 18),
                          onPressed: _quantity < widget.product.stock
                              ? () {
                                  setState(() => _quantity++);
                                }
                              : null,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 16),

                  // Add to cart button
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: widget.product.inStock ? _addToCart : null,
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text('Add To Cart'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ColorVariations extends StatelessWidget {
  final List<ProductVariation> variations;
  final String? selectedValue;
  final Function(String) onChanged;

  const _ColorVariations({
    required this.variations,
    required this.selectedValue,
    required this.onChanged,
  });

  Color _getColor(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'black':
        return Colors.black;
      case 'blue':
        return Colors.blue;
      case 'red':
        return Colors.red;
      case 'green':
        return Colors.green;
      case 'white':
        return Colors.white;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      children: variations.map((variation) {
        final isSelected = variation.value == selectedValue;
        return GestureDetector(
          onTap: () => onChanged(variation.value),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _getColor(variation.value),
              border: Border.all(
                color: isSelected
                    ? AppTheme.primaryColor
                    : AppTheme.borderColor,
                width: isSelected ? 3 : 1,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _StorageVariations extends StatelessWidget {
  final List<ProductVariation> variations;
  final String? selectedValue;
  final double basePrice;
  final Function(String) onChanged;

  const _StorageVariations({
    required this.variations,
    required this.selectedValue,
    required this.basePrice,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: variations.map((variation) {
        final isSelected = variation.value == selectedValue;
        final price = basePrice + (variation.priceAdjustment ?? 0);

        return GestureDetector(
          onTap: () => onChanged(variation.value),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primaryColor : Colors.white,
              border: Border.all(
                color: isSelected
                    ? AppTheme.primaryColor
                    : AppTheme.borderColor,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(
                  variation.value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : AppTheme.textPrimary,
                  ),
                ),
                Text(
                  'LKR ${price.toInt()}',
                  style: TextStyle(
                    fontSize: 11,
                    color: isSelected ? Colors.white70 : AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
