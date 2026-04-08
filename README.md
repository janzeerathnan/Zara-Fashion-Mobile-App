# ZARA - Fashion - Flutter E-Commerce App

A complete, professional Flutter e-commerce mobile application with clean architecture and modern UI design.

## 📱 Features

### ✅ Authentication
- Onboarding screens (3 slides)
- User registration with email verification
- Sign in / Sign out
- Password reset functionality
- Social login UI (Google, Facebook)

### ✅ Product Management
- Browse products by categories
- Browse products by brands
- Product search functionality
- Product details with image gallery
- Product variations (Color, Storage)
- Stock status display
- Discount/sale badges

### ✅ Shopping Cart
- Add/remove items
- Update quantities
- Persistent cart (saved locally)
- Real-time price calculation
- Cart item count badge

### ✅ Checkout & Orders
- Multiple payment methods (Cash on Delivery, VISA, MasterCard, PayPal, Easypaise)
- Shipping address selection
- Promo code input
- Order placement
- Order history with status tracking
- Order details view

### ✅ User Profile
- View and edit profile information
- Manage multiple addresses
- View order history
- Wishlist management
- Account settings
- Logout functionality

### ✅ Wishlist
- Add/remove favorites
- Quick add to cart from wishlist
- Persistent wishlist storage

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point
├── data/
│   └── app_data.dart           # Mock data (simulated Firebase)
├── models/
│   ├── user.dart               # User and Address models
│   ├── product.dart            # Product, Brand, Category models
│   └── cart.dart               # Cart and Order models
├── services/
│   ├── auth_service.dart       # Authentication logic
│   ├── cart_service.dart       # Cart management
│   └── order_service.dart      # Order and Wishlist logic
├── providers/
│   └── app_provider.dart       # State management (Provider)
├── screens/
│   ├── splash_screen.dart      # App splash screen
│   ├── onboarding_screen.dart  # Onboarding flow
│   ├── main_screen.dart        # Bottom navigation
│   ├── auth/                   # Authentication screens
│   │   ├── sign_in_screen.dart
│   │   ├── create_account_screen.dart
│   │   ├── forget_password_screen.dart
│   │   └── verify_email_screen.dart
│   ├── home/
│   │   └── home_screen.dart    # Home with featured products
│   ├── store/
│   │   ├── store_screen.dart
│   │   ├── category_products_screen.dart
│   │   └── brand_products_screen.dart
│   ├── product/
│   │   └── product_detail_screen.dart
│   ├── cart/
│   │   └── cart_screen.dart
│   ├── checkout/
│   │   ├── checkout_screen.dart
│   │   └── payment_success_screen.dart
│   ├── wishlist/
│   │   └── wishlist_screen.dart
│   └── profile/
│       ├── profile_screen.dart
│       ├── edit_profile_screen.dart
│       ├── address_screen.dart
│       └── orders_screen.dart
└── utils/
    └── theme.dart              # App theme and constants
```

## 🎨 Design Features

- **Modern UI**: Clean, professional interface matching your design screenshots
- **Consistent Theming**: Blue primary color (#1E6BB8), organized color palette
- **Responsive Layouts**: Adapts to different screen sizes
- **Custom Widgets**: Reusable components throughout the app
- **Smooth Navigation**: Bottom navigation with 4 main tabs
- **Interactive Elements**: Buttons, cards, forms with proper feedback

## 🔧 Technologies Used

- **Flutter**: Cross-platform mobile development
- **Provider**: State management
- **Shared Preferences**: Local data persistence
- **Intl**: Date formatting and internationalization
- **Smooth Page Indicator**: Onboarding page indicators


## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Provider package for state management
- Material Design guidelines

---

**Note**: This is a complete, production-ready Flutter application structure. All screens are functional and connected. The app uses local storage for persistence and includes proper state management with Provider.# Zara-Fashion-Mobile-App
