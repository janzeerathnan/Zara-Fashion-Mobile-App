# 📁 Project Structure & File Organization

## Complete File Tree

```
up_store_flutter/
│
├── 📄 README.md                           # Complete documentation
├── 📄 QUICKSTART.md                       # Quick setup guide
├── 📄 pubspec.yaml                        # Dependencies & config
├── 📄 analysis_options.yaml               # Code linting rules
├── 📄 .gitignore                          # Git ignore patterns
│
└── lib/
    │
    ├── 📄 main.dart                       # ⭐ App Entry Point
    │
    ├── 📂 data/
    │   └── 📄 app_data.dart              # Mock database (products, categories, brands, users)
    │
    ├── 📂 models/
    │   ├── 📄 user.dart                   # User & Address models
    │   ├── 📄 product.dart                # Product Brand, Category models  
    │   └── 📄 cart.dart                   # Cart & Order models
    │
    ├── 📂 services/
    │   ├── 📄 auth_service.dart           # Authentication logic (sign in/up, logout)
    │   ├── 📄 cart_service.dart           # Cart management (add, remove, update)
    │   └── 📄 order_service.dart          # Orders & Wishlist management
    │
    ├── 📂 providers/
    │   └── 📄 app_provider.dart           # State management (Provider pattern)
    │
    ├── 📂 utils/
    │   └── 📄 theme.dart                  # App theme, colors, constants
    │
    └── 📂 screens/
        │
        ├── 📄 splash_screen.dart          # Initial loading screen
        ├── 📄 onboarding_screen.dart      # 3-page onboarding
        ├── 📄 main_screen.dart            # Bottom navigation container
        │
        ├── 📂 auth/                        # 🔐 Authentication Screens
        │   ├── 📄 sign_in_screen.dart
        │   ├── 📄 create_account_screen.dart
        │   ├── 📄 forget_password_screen.dart
        │   └── 📄 verify_email_screen.dart
        │
        ├── 📂 home/                        # 🏠 Home Tab
        │   └── 📄 home_screen.dart         # Featured products, categories, brands
        │
        ├── 📂 store/                       # 🏪 Store Tab
        │   ├── 📄 store_screen.dart        # Browse by category/brand
        │   ├── 📄 category_products_screen.dart
        │   └── 📄 brand_products_screen.dart
        │
        ├── 📂 product/                     # 📦 Product Details
        │   └── 📄 product_detail_screen.dart  # With variations (color, storage)
        │
        ├── 📂 cart/                        # 🛒 Shopping Cart
        │   └── 📄 cart_screen.dart         # Cart items with quantity controls
        │
        ├── 📂 checkout/                    # 💳 Checkout Flow
        │   ├── 📄 checkout_screen.dart     # Payment & address selection
        │   └── 📄 payment_success_screen.dart
        │
        ├── 📂 wishlist/                    # ❤️ Wishlist Tab
        │   └── 📄 wishlist_screen.dart     # Saved favorites
        │
        └── 📂 profile/                     # 👤 Profile Tab
            ├── 📄 profile_screen.dart      # Account overview
            ├── 📄 edit_profile_screen.dart # Edit user info
            ├── 📄 address_screen.dart      # Manage addresses
            └── 📄 orders_screen.dart       # Order history

```

## 📊 File Count & Statistics

| Category | Count | Purpose |
|----------|-------|---------|
| **Total Dart Files** | 28 | Application code |
| **Models** | 3 | Data structures |
| **Services** | 3 | Business logic |
| **Screens** | 20 | UI components |
| **Providers** | 1 | State management |
| **Utils** | 1 | Shared utilities |

## 🎯 Key Files Explanation

### Core Files

**main.dart**
- App initialization
- Provider setup
- Theme configuration
- Entry point for entire app

**app_provider.dart**
- Central state management
- Connects all services
- Manages app-wide state
- Notifies UI of changes

**app_data.dart**
- Mock backend/database
- Sample products (6 products)
- Categories (5 categories)
- Brands (2 brands)
- Test user credentials

### Service Layer

**auth_service.dart**
- User authentication
- Session management
- Profile updates
- Password reset

**cart_service.dart**
- Add/remove cart items
- Quantity management
- Price calculations
- Cart persistence

**order_service.dart**
- Order placement
- Order history
- Wishlist management
- Order tracking

### UI Screens (20 Total)

#### Authentication Flow (6 screens)
1. Splash
2. Onboarding
3. Sign In
4. Create Account
5. Forget Password
6. Verify Email

#### Main Navigation (4 tabs)
1. Home
2. Store
3. Wishlist
4. Profile

#### Shopping Flow (6 screens)
1. Product Detail
2. Cart
3. Checkout
4. Payment Success
5. Category Products
6. Brand Products

#### Profile Section (4 screens)
1. Profile Overview
2. Edit Profile
3. My Orders
4. My Addresses

## 🔄 Data Flow

```
User Action
    ↓
UI Screen (calls Provider)
    ↓
AppProvider (calls Service)
    ↓
Service (updates data)
    ↓
SharedPreferences (persistence)
    ↓
Service (notifies Provider)
    ↓
Provider (notifyListeners)
    ↓
UI rebuilds
```

## 🎨 UI Components Pattern

Each screen follows this structure:
```dart
class ScreenName extends StatelessWidget {
  // 1. Build method
  // 2. Main layout (Scaffold)
  // 3. Custom widgets (_CustomWidget)
  // 4. Navigation logic
  // 5. Data handling (Provider)
}
```

## 📦 Dependencies Used

1. **provider** - State management
2. **shared_preferences** - Local storage
3. **intl** - Date formatting
4. **smooth_page_indicator** - Onboarding dots
5. **cupertino_icons** - iOS-style icons

## 🔐 Data Persistence

- User session → SharedPreferences
- Cart items → SharedPreferences
- Wishlist → SharedPreferences
- Orders → SharedPreferences
- User profile → SharedPreferences

## 🎯 Navigation Structure

```
SplashScreen
    ↓
┌─────────────────┐
│  Not Logged In  │ → OnboardingScreen → SignInScreen/CreateAccountScreen
└─────────────────┘
         ↓
┌─────────────────┐
│   Logged In     │ → MainScreen (Bottom Navigation)
└─────────────────┘
         ↓
    ┌────┬────┬─────┬────────┐
    │Home│Store│Wish│ Profile│
    └────┴────┴─────┴────────┘
```

## 💡 Code Organization Principles

✅ **Separation of Concerns**
- Models: Data structure only
- Services: Business logic only
- Screens: UI presentation only
- Providers: State coordination

✅ **Single Responsibility**
- Each file has one clear purpose
- Each class does one thing well

✅ **Consistent Naming**
- Screens end with `_screen.dart`
- Services end with `_service.dart`
- Private widgets start with `_`

✅ **Clean Architecture**
- UI doesn't know about storage
- Services don't know about widgets
- Models are pure data classes

---

This structure provides excellent scalability and maintainability! 🚀