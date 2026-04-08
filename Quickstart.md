# 🚀 Quick Start Guide

## Step-by-Step Setup

### 1. Install Flutter (if not already installed)

**Windows/macOS/Linux:**
```bash
# Download Flutter SDK from: https://docs.flutter.dev/get-started/install
# Extract and add to PATH
```

### 2. Verify Flutter Installation
```bash
flutter doctor
```
Fix any issues shown by the doctor command.

### 3. Setup the Project

```bash
# Navigate to project directory
cd up_store_flutter

# Get dependencies
flutter pub get
```

### 4. Run the App

**On Android Emulator/Device:**
```bash
flutter run
```

**On iOS Simulator (macOS only):**
```bash
flutter run -d ios
```

**On Chrome (Web):**
```bash
flutter run -d chrome
```

## 📱 Testing the App

### Default Test Account
- **Email**: test@example.com
- **Password**: password123

### Creating a New Account
1. Open the app
2. Go through onboarding
3. Click "Create Account"
4. Fill in the form with your details
5. Click "Create Account" button

### Shopping Flow Test
1. Sign in with test account
2. Browse products on Home tab
3. Click on any product
4. Select color and storage options
5. Adjust quantity
6. Click "Add to Cart"
7. Go to Cart (icon in header)
8. Review items and click "Checkout"
9. Select payment method
10. Select shipping address
11. Click "Checkout" to place order
12. View orders in Profile → My Orders

## 🎨 Project Features

### ✅ Completed Features
- [x] Complete Authentication Flow
- [x] Product Browsing (Categories, Brands)
- [x] Product Details with Variations
- [x] Shopping Cart Management
- [x] Checkout & Payment Selection
- [x] Order History
- [x] Wishlist
- [x] Profile Management
- [x] Address Management
- [x] Responsive Design
- [x] Local Data Persistence

### 📱 All Screens Implemented
1. Splash Screen
2. Onboarding (3 screens)
3. Sign In
4. Create Account
5. Forget Password
6. Verify Email
7. Account Created Success
8. Home
9. Store
10. Category Products
11. Brand Products
12. Product Detail
13. Cart
14. Checkout
15. Payment Success
16. Wishlist
17. Profile
18. Edit Profile
19. My Orders
20. My Addresses

## 🔧 Customization Guide

### Change App Colors
Edit `lib/utils/theme.dart`:
```dart
static const Color primaryColor = Color(0xFF1E6BB8);  // Your color
static const Color secondaryColor = Color(0xFF2563EB);
static const Color accentColor = Color(0xFFF59E0B);
```

### Add Products
Edit `lib/data/app_data.dart`:
```dart
static final List<Product> products = [
  Product(
    id: 'unique_id',
    name: 'Product Name',
    price: 99.99,
    // ... other fields
  ),
];
```

### Modify App Name
Edit `pubspec.yaml`:
```yaml
name: your_app_name
```

## 📂 Project Structure

```
up_store_flutter/
├── lib/
│   ├── main.dart                 ← App Entry Point
│   ├── data/                     ← Mock Data (Backend Simulation)
│   ├── models/                   ← Data Models
│   ├── services/                 ← Business Logic
│   ├── providers/                ← State Management
│   ├── screens/                  ← UI Screens
│   └── utils/                    ← Themes & Constants
├── pubspec.yaml                  ← Dependencies
└── README.md                     ← Full Documentation
```

## 🎯 Common Commands

```bash
# Get dependencies
flutter pub get

# Run app
flutter run

# Build APK (Android)
flutter build apk --release

# Build iOS (macOS only)
flutter build ios --release

# Clean build
flutter clean

# Check for issues
flutter doctor

# Format code
dart format lib/
```

## 🐛 Troubleshooting

### Issue: "Packages not found"
```bash
flutter pub get
flutter clean
flutter pub get
```

### Issue: "Gradle build failed"
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter run
```

### Issue: "CocoaPods error" (iOS)
```bash
cd ios
pod install
cd ..
flutter run
```

## 📊 App Statistics

- **Total Screens**: 20+
- **Models**: 5 (User, Product, Cart, Order, Address)
- **Services**: 4 (Auth, Cart, Order, Wishlist)
- **Lines of Code**: ~3000+
- **Dependencies**: 5 main packages

## 🎓 Learning Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [Material Design](https://material.io/design)

## ✅ Next Steps

1. ✅ Run the app and test all features
2. ✅ Customize colors and branding
3. ✅ Add your own products
4. ⬜ Integrate real backend (Firebase/REST API)
5. ⬜ Add payment gateway
6. ⬜ Deploy to App Store/Play Store

## 💡 Tips

- Use hot reload (press `r` in terminal) while developing
- Test on both Android and iOS if possible
- Check Flutter DevTools for debugging
- Use `flutter analyze` to check for code issues

## 📞 Support

For Flutter-related issues:
- [Flutter Community](https://flutter.dev/community)
- [Stack Overflow - Flutter Tag](https://stackoverflow.com/questions/tagged/flutter)

---

**Happy Coding! 🎉**