import '../models/product.dart';

class AppData {
  // Categories
  static final List<Category> categories = [
    Category(id: '1', name: 'Men', icon: '👔'),
    Category(id: '2', name: 'Women', icon: '👗'),
    Category(id: '3', name: 'Babys', icon: '🍼'),
    Category(id: '4', name: 'Shoes', icon: '👟'),
  ];

  // Brands
  static final List<Brand> brands = [
    Brand(
      id: '1',
      name: 'Zara',
      logo: 'Z',
      productCount: 320,
      isVerified: true,
    ),
    Brand(
      id: '2',
      name: 'Nike',
      logo: '✓',
      productCount: 145,
      isVerified: true,
    ),
    Brand(id: '3', name: 'H&M', logo: 'H', productCount: 200, isVerified: true),
  ];

  // Products
  static final List<Product> products = [
    // Men
    Product(
      id: '1',
      name: 'Classic White T-Shirt',
      description: 'A premium cotton classic white t-shirt for everyday wear.',
      brand: 'Zara',
      category: 'Men',
      subCategory: 'T-Shirts',
      price: 4500,
      images: [
        'assets/Men/men-image-01.jpg',
        'assets/Men/men-image-02.jpg',
        'assets/Men/men-image-03.jpg',
        'assets/Men/men-image-04.jpg',
        'assets/Men/men-image-05.jpg',
      ],
      variations: [
        ProductVariation(id: 'v1', type: 'size', value: 'M', stock: 10),
        ProductVariation(id: 'v2', type: 'size', value: 'L', stock: 15),
      ],
      stock: 25,
      isFeatured: true,
      rating: 4.8,
    ),
    Product(
      id: '2',
      name: 'Denim Jacket',
      description: 'Classic blue denim jacket with vintage wash.',
      brand: 'Zara',
      category: 'Men',
      subCategory: 'Jackets',
      price: 12000,
      salePrice: 9500,
      discountPercent: 20,
      images: [
        'assets/Men/men-image-01.jpg',
        'assets/Men/men-image-02.jpg',
        'assets/Men/men-image-03.jpg',
        'assets/Men/men-image-04.jpg',
        'assets/Men/men-image-05.jpg',
      ],
      stock: 15,
      isFeatured: true,
      rating: 4.6,
    ),
    Product(
      id: '3',
      name: 'Formal Navy Suit',
      description:
          'Elegant tailored navy suit for formal professional occasions.',
      brand: 'Zara',
      category: 'Men',
      subCategory: 'Suits',
      price: 35000,
      images: [
        'assets/Men/men-image-01.jpg',
        'assets/Men/men-image-02.jpg',
        'assets/Men/men-image-03.jpg',
        'assets/Men/men-image-04.jpg',
        'assets/Men/men-image-05.jpg',
      ],
      stock: 8,
      rating: 4.9,
    ),
    Product(
      id: '4',
      name: 'Casual Grey Hoodie',
      description: 'Warm and comfortable grey hoodie for casual outings.',
      brand: 'H&M',
      category: 'Men',
      subCategory: 'Hoodies',
      price: 6500,
      images: [
        'assets/Men/men-image-01.jpg',
        'assets/Men/men-image-02.jpg',
        'assets/Men/men-image-03.jpg',
        'assets/Men/men-image-04.jpg',
        'assets/Men/men-image-05.jpg',
      ],
      stock: 45,
      isFeatured: true,
      rating: 4.5,
    ),
    Product(
      id: '5',
      name: 'Plaid Pattern Shirt',
      description: 'Modern slim-fit plaid shirt.',
      brand: 'Zara',
      category: 'Men',
      subCategory: 'Shirts',
      price: 5500,
      images: [
        'assets/Men/men-image-01.jpg',
        'assets/Men/men-image-02.jpg',
        'assets/Men/men-image-03.jpg',
        'assets/Men/men-image-04.jpg',
        'assets/Men/men-image-05.jpg',
      ],
      stock: 20,
      rating: 4.2,
    ),

    // Women
    Product(
      id: '6',
      name: 'Red Summer Dress',
      description: 'Beautiful flowing red dress ideal for summer parties.',
      brand: 'Zara',
      category: 'Women',
      subCategory: 'Dresses',
      price: 8500,
      salePrice: 6500,
      discountPercent: 23,
      images: [
        'assets/Women/womrn-image-01.jpg',
        'assets/Women/womrn-image-02.jpg',
        'assets/Women/womrn-image-03.jpg',
        'assets/Women/womrn-image-04.jpg',
        'assets/Women/womrn-image-05.jpg',
      ],
      stock: 30,
      isFeatured: true,
      rating: 4.9,
    ),
    Product(
      id: '7',
      name: 'Black Leather Jacket',
      description: 'Edgy black leather jacket with silver zippers.',
      brand: 'Zara',
      category: 'Women',
      subCategory: 'Jackets',
      price: 15500,
      images: [
        'assets/Women/womrn-image-01.jpg',
        'assets/Women/womrn-image-02.jpg',
        'assets/Women/womrn-image-03.jpg',
        'assets/Women/womrn-image-04.jpg',
        'assets/Women/womrn-image-05.jpg',
      ],
      stock: 12,
      isFeatured: true,
      rating: 4.7,
    ),
    Product(
      id: '8',
      name: 'Casual Silk Blouse',
      description: 'Elegant cream silk blouse for work or evening wear.',
      brand: 'H&M',
      category: 'Women',
      subCategory: 'Tops',
      price: 4800,
      images: [
        'assets/Women/womrn-image-01.jpg',
        'assets/Women/womrn-image-02.jpg',
        'assets/Women/womrn-image-03.jpg',
        'assets/Women/womrn-image-04.jpg',
        'assets/Women/womrn-image-05.jpg',
      ],
      stock: 40,
      rating: 4.5,
    ),
    Product(
      id: '9',
      name: 'High-waist Mom Jeans',
      description: 'Comfortable and trendy high-waisted denim jeans.',
      brand: 'Zara',
      category: 'Women',
      subCategory: 'Jeans',
      price: 7500,
      images: [
        'assets/Women/womrn-image-01.jpg',
        'assets/Women/womrn-image-02.jpg',
        'assets/Women/womrn-image-03.jpg',
        'assets/Women/womrn-image-04.jpg',
        'assets/Women/womrn-image-05.jpg',
      ],
      stock: 22,
      rating: 4.6,
    ),
    Product(
      id: '10',
      name: 'Wool Winter Coat',
      description: 'Long beige wool coat to keep you warm and stylish.',
      brand: 'Zara',
      category: 'Women',
      subCategory: 'Coats',
      price: 22000,
      salePrice: 18000,
      discountPercent: 18,
      images: [
        'assets/Women/womrn-image-01.jpg',
        'assets/Women/womrn-image-02.jpg',
        'assets/Women/womrn-image-03.jpg',
        'assets/Women/womrn-image-04.jpg',
        'assets/Women/womrn-image-05.jpg',
      ],
      stock: 10,
      isFeatured: true,
      rating: 4.8,
    ),
    Product(
      id: '11',
      name: 'Floral Midi Skirt',
      description: 'Lightweight pleated floral skirt.',
      brand: 'H&M',
      category: 'Women',
      subCategory: 'Skirts',
      price: 5200,
      images: [
        'assets/Women/womrn-image-01.jpg',
        'assets/Women/womrn-image-02.jpg',
        'assets/Women/womrn-image-03.jpg',
        'assets/Women/womrn-image-04.jpg',
        'assets/Women/womrn-image-05.jpg',
      ],
      stock: 28,
      rating: 4.4,
    ),

    // Babys
    Product(
      id: '12',
      name: 'Organic Cotton Romper',
      description: 'Soft and breathable romper for active toddlers.',
      brand: 'H&M',
      category: 'Babys',
      subCategory: 'Rompers',
      price: 3200,
      images: [
        'assets/Baby/baby-image-01.webp',
        'assets/Baby/baby-image-02.webp',
        'assets/Baby/baby-image-03.webp',
        'assets/Baby/baby-image-04.webp',
        'assets/Baby/baby-image-05.webp',
      ],
      stock: 35,
      isFeatured: true,
      rating: 4.8,
    ),
    Product(
      id: '13',
      name: 'Bear Ear Beanie',
      description: 'Warm winter beanie with cute bear ears.',
      brand: 'Zara',
      category: 'Babys',
      subCategory: 'Accessories',
      price: 1800,
      images: [
        'assets/Baby/baby-image-01.webp',
        'assets/Baby/baby-image-02.webp',
        'assets/Baby/baby-image-03.webp',
        'assets/Baby/baby-image-04.webp',
        'assets/Baby/baby-image-05.webp',
      ],
      stock: 50,
      rating: 4.9,
    ),
    Product(
      id: '14',
      name: 'Toddler Striped Tee',
      description: 'Comfortable everyday striped t-shirt for kids.',
      brand: 'H&M',
      category: 'Babys',
      subCategory: 'Tops',
      price: 2500,
      images: [
        'assets/Baby/baby-image-01.webp',
        'assets/Baby/baby-image-02.webp',
        'assets/Baby/baby-image-03.webp',
        'assets/Baby/baby-image-04.webp',
        'assets/Baby/baby-image-05.webp',
      ],
      stock: 45,
      isFeatured: true,
      rating: 4.5,
    ),
    Product(
      id: '15',
      name: 'Chunky Knit Sweater',
      description: 'Adorable chunky knitted sweater.',
      brand: 'Zara',
      category: 'Babys',
      subCategory: 'Sweaters',
      price: 4500,
      images: [
        'assets/Baby/baby-image-01.webp',
        'assets/Baby/baby-image-02.webp',
        'assets/Baby/baby-image-03.webp',
        'assets/Baby/baby-image-04.webp',
        'assets/Baby/baby-image-05.webp',
      ],
      stock: 20,
      rating: 4.7,
    ),
    Product(
      id: '16',
      name: 'Polka Dot Onesie',
      description: 'Cute red and white polka dot onesie.',
      brand: 'H&M',
      category: 'Babys',
      subCategory: 'Sets',
      price: 2800,
      images: [
        'assets/Baby/baby-image-01.webp',
        'assets/Baby/baby-image-02.webp',
        'assets/Baby/baby-image-03.webp',
        'assets/Baby/baby-image-04.webp',
        'assets/Baby/baby-image-05.webp',
      ],
      stock: 30,
      rating: 4.6,
    ),

    // Shoes
    Product(
      id: '17',
      name: 'Nike Air Max Running',
      description: 'Performance running shoes with dynamic air cushioning.',
      brand: 'Nike',
      category: 'Shoes',
      subCategory: 'Sneakers',
      price: 24500,
      salePrice: 19500,
      discountPercent: 20,
      images: [
        'assets/Shoes/shoe-image-01.webp',
        'assets/Shoes/shoe-image-02.webp',
        'assets/Shoes/shoe-image-03.webp',
        'assets/Shoes/shoe-image-04.webp',
        'assets/Shoes/shoe-image-05.webp',
      ],
      stock: 18,
      isFeatured: true,
      rating: 4.9,
    ),
    Product(
      id: '18',
      name: 'Classic Leather Oxfords',
      description: 'Premium brown leather formal shoes.',
      brand: 'Zara',
      category: 'Shoes',
      subCategory: 'Formal',
      price: 16000,
      images: [
        'assets/Shoes/shoe-image-01.webp',
        'assets/Shoes/shoe-image-02.webp',
        'assets/Shoes/shoe-image-03.webp',
        'assets/Shoes/shoe-image-04.webp',
        'assets/Shoes/shoe-image-05.webp',
      ],
      stock: 22,
      rating: 4.7,
    ),
    Product(
      id: '19',
      name: 'Casual Canvas Sneakers',
      description: 'Versatile low-top canvas sneakers for everyday wear.',
      brand: 'Nike',
      category: 'Shoes',
      subCategory: 'Casual',
      price: 8500,
      images: [
        'assets/Shoes/shoe-image-01.webp',
        'assets/Shoes/shoe-image-02.webp',
        'assets/Shoes/shoe-image-03.webp',
        'assets/Shoes/shoe-image-04.webp',
        'assets/Shoes/shoe-image-05.webp',
      ],
      stock: 40,
      isFeatured: true,
      rating: 4.6,
    ),
    Product(
      id: '20',
      name: 'Elegant Red Pumps',
      description: 'Statement red high heels for special events.',
      brand: 'Zara',
      category: 'Shoes',
      subCategory: 'Heels',
      price: 12500,
      images: [
        'assets/Shoes/shoe-image-01.webp',
        'assets/Shoes/shoe-image-02.webp',
        'assets/Shoes/shoe-image-03.webp',
        'assets/Shoes/shoe-image-04.webp',
        'assets/Shoes/shoe-image-05.webp',
      ],
      stock: 15,
      rating: 4.8,
    ),
    Product(
      id: '21',
      name: 'Minimalist White Sneakers',
      description: 'Clean and modern white leather sneakers.',
      brand: 'H&M',
      category: 'Shoes',
      subCategory: 'Sneakers',
      price: 9000,
      images: [
        'assets/Shoes/shoe-image-01.webp',
        'assets/Shoes/shoe-image-02.webp',
        'assets/Shoes/shoe-image-03.webp',
        'assets/Shoes/shoe-image-04.webp',
        'assets/Shoes/shoe-image-05.webp',
      ],
      stock: 28,
      isFeatured: true,
      rating: 4.5,
    ),
  ];

  // Banners
  static final List<Map<String, String>> banners = [
    {
      'image':
          'https://via.placeholder.com/800x400/F59E0B/FFFFFF?text=Autumn+Brings+New+Outfits',
      'title': 'Autumn brings new outfits',
      'subtitle': 'DISCOVER OUR COLLECTION',
    },
  ];

  // Sample users (for testing)
  static final List<Map<String, dynamic>> users = [
    {
      'email': 'test@example.com',
      'password': 'password123',
      'userData': {
        'id': '1',
        'firstName': 'Unknown',
        'lastName': 'Pro',
        'email': 'unknownpro@gmail.com',
        'phoneNumber': '+92123456789',
        'gender': 'Male',
        'profileImage': null,
        'addresses': [
          {
            'id': '1',
            'name': 'Unknown Pro',
            'phoneNumber': '+92123456789',
            'street': '295, Hyderabad',
            'city': 'Sindh',
            'state': 'Sindh',
            'postalCode': '71000',
            'country': 'Pakistan',
            'isDefault': true,
          },
        ],
      },
    },
  ];

  // Get products by category
  static List<Product> getProductsByCategory(String categoryId) {
    final categoryName = categories.firstWhere((c) => c.id == categoryId).name;
    return products.where((p) => p.category == categoryName).toList();
  }

  // Get products by brand
  static List<Product> getProductsByBrand(String brandName) {
    return products.where((p) => p.brand == brandName).toList();
  }

  // Get featured products
  static List<Product> getFeaturedProducts() {
    return products.where((p) => p.isFeatured).toList();
  }

  // Search products
  static List<Product> searchProducts(String query) {
    final lowercaseQuery = query.toLowerCase();
    return products
        .where(
          (p) =>
              p.name.toLowerCase().contains(lowercaseQuery) ||
              p.brand.toLowerCase().contains(lowercaseQuery) ||
              p.category.toLowerCase().contains(lowercaseQuery),
        )
        .toList();
  }
}
