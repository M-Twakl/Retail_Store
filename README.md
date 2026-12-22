<div align="center">
  <img src="assets/images/app_icon.png" alt="Retail Store App Icon" width="110" />
  <h1>Retail Store</h1>
  <p>
    <strong>A live Flutter e-commerce &amp; grocery delivery application built with Clean Architecture, BLoC/Cubit, GetIt DI, Dio, DummyJSON, and TheMealDB.</strong>
  </p>

  <p>
    <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter" />
    <img src="https://img.shields.io/badge/Dart-3.12+-0175C2?logo=dart&logoColor=white" alt="Dart" />
    <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-10B981" alt="Clean Architecture" />
    <img src="https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-4EDEA3" alt="BLoC / Cubit" />
    <img src="https://img.shields.io/badge/DI-GetIt-FF5E00" alt="GetIt" />
    <img src="https://img.shields.io/badge/APIs-DummyJSON%20%26%20TheMealDB-F59E0B" alt="DummyJSON & TheMealDB" />
    <img src="https://img.shields.io/badge/L10n-EN%20%2F%20AR%20(RTL)-6366F1" alt="English & Arabic RTL" />
  </p>
</div>

---

## Overview

**Retail Store** is a full-featured mobile shopping and grocery delivery application transformed from a static UI prototype into a live, maintainable **Clean Architecture** Flutter app. Users can sign in or register, browse live food categories, search products in real time, inspect detailed product pages, manage a persistent shopping cart, place and track orders, and customize their experience with **Light/Dark themes** and **English/Arabic (RTL)** localization.

The codebase separates concerns into `data`, `domain`, and `presentation` layers per feature, backed by **`get_it`** dependency injection, dual **`dio`** HTTP clients, and **`shared_preferences`** local persistence.

---

## Key Features

### 1. Splash, Onboarding & Authentication
- **Branded Splash & Auto-Login:** `SplashScreen` checks cached session tokens via `AuthCubit` and routes authenticated users directly to `HomeNavigatorScreen` or new users to `OnBoardingScreen`.
- **Sign In & Sign Up:** Form-validated authentication (`Validators`) integrated with **DummyJSON** (`/auth/login`, `/users/add`), Bearer-token injection via `Dio` interceptors, and local registration persistence so newly created accounts can sign back in across restarts.
- **One-Tap Demo Access:** Built-in **Use Demo** button (`emilys` / `emilyspass`) on the Sign In screen for instant evaluation.

### 2. Live Catalog, Search & Product Details
- **Dynamic Home & Explore:** Fetches live categories (`/categories.php`) and popular deals (`/filter.php`) from **TheMealDB** with pull-to-refresh and error retry states.
- **Real-Time Search & Category Filtering:** Instant meal search (`/search.php`) on the Explore tab and dedicated `CategoryProductsScreen` grids.
- **Product Details Screen:** Hero image transition, deterministic unit pricing (`PriceHelper`), full product descriptions (`/lookup.php`), interactive `- / +` quantity selector, persistent favorite heart toggle, and direct **Add To Cart** integration.

### 3. Persistent Shopping Cart & Order Lifecycle
- **Interactive Cart:** Add/remove items, adjust quantities inline, swipe-to-dismiss (`Dismissible`), view live subtotals, and see a real-time item count badge on the bottom navigation bar.
- **Local Persistence + Remote Sync:** Cart items persist locally via `shared_preferences` and sync to DummyJSON (`/carts/add`).
- **Ongoing & History Orders:** Checking out creates a live order under the **Ongoing** tab with actions to **Mark Delivered** or **Cancel**, automatically moving completed or cancelled orders to **History**.

### 4. Profile, App Settings & Preferences
- **User Profile:** Centered avatar header with realistic portrait fallback, plus **Edit Profile** (`PUT /users/{id}` + local cache update), **Change Password**, **Notifications** toggle, and **Logout**.
- **Light & Dark Mode:** Instant theme switching managed by `ThemeCubit` and persisted across sessions.
- **Bilingual (English & Arabic RTL):** Full localization via `AppLocalizations` and `LocaleCubit` with automatic RTL layout mirroring.

### 5. Custom Branding & Launcher Icons
- Configured **`flutter_native_splash`** and **`flutter_launcher_icons`** with a custom adaptive Android launcher icon (`assets/images/app_icon.png`).

---

## Screenshots & Demo

### App Demo
> *Add your 30–40s screen recording here (on GitHub, drag and drop your `.mp4` directly into the README editor to embed a playable video).*

| Sign In | Home (Shop) | Explore & Search | Product Details |
| :---: | :---: | :---: | :---: |
| ![Sign In](assets/screenshots/signin.png) | ![Home](assets/screenshots/home.png) | ![Explore](assets/screenshots/explore.png) | ![Product Details](assets/screenshots/product_details.png) |

| Cart | Orders | Profile (Dark Mode) | Arabic (RTL) |
| :---: | :---: | :---: | :---: |
| ![Cart](assets/screenshots/cart.png) | ![Orders](assets/screenshots/orders.png) | ![Profile Dark](assets/screenshots/profile_dark.png) | ![Arabic RTL](assets/screenshots/home_ar_rtl.png) |

---

## Architecture & Project Structure

The project is organized around **Clean Architecture** per feature, decoupling UI (`presentation`), business contracts (`domain`), and API/storage implementations (`data`):

```text
lib/
├── core/
│   ├── constants/        # API endpoints (ApiConstants), StorageKeys, AppAssets
│   ├── di/               # GetIt service locator (injection_container.dart)
│   ├── error/            # Custom Exceptions & Failure classes
│   ├── localization/     # AppLocalizations (EN / AR) & LocaleCubit
│   ├── network/          # DioClient (DummyJSON & TheMealDB) + AuthInterceptor
│   ├── storage/          # LocalStorageService (SharedPreferences wrapper)
│   ├── theme/            # AppColors, AppTextStyles, AppTheme (Light/Dark), ThemeCubit
│   ├── utils/            # Deterministic PriceHelper & form Validators
│   └── widgets/          # AppButton, AppOutlinedButton, AppFormField, NetworkImageWithFallback
├── features/
│   ├── splash/           # Branded splash & session check
│   ├── onboarding/       # Welcome flow
│   ├── auth/             # Login, Sign Up, session & local user persistence
│   ├── home_navigator/   # 5-tab BottomNavigationBar shell with live cart badge
│   ├── catalog/          # Home, Categories, Search, CategoryProducts & ProductDetails
│   ├── cart/             # Persistent cart & DummyJSON sync
│   ├── orders/           # Ongoing & History order lifecycle
│   └── profile/          # User profile, theme/language settings, logout
└── main.dart
```

### Dual API & Persistence Architecture
- **DummyJSON (`https://dummyjson.com`)** — Handles JWT authentication (`POST /auth/login`), simulated sign-up (`POST /users/add`), profile retrieval/updates (`GET /auth/me`, `PUT /users/{id}`), and cart synchronization (`POST /carts/add`).
- **TheMealDB (`https://www.themealdb.com/api/json/v1/1`)** — Powers live categories (`GET /categories.php`), category filtering (`GET /filter.php?c=`), search (`GET /search.php?s=`), and product details (`GET /lookup.php?i=`).
- **`shared_preferences` (`LocalStorageService`)** — Persists JWT tokens, cached user profiles, locally registered accounts, cart items, favorites, order history, theme mode, notification settings, and selected locale.

---

## Tech Stack

| Category | Packages / Services |
| :--- | :--- |
| **Framework** | Flutter (Material 3), Dart (`^3.12.2`) |
| **State Management** | `flutter_bloc` (Cubit), `equatable` |
| **Dependency Injection** | `get_it` |
| **Networking** | `dio` |
| **Local Persistence** | `shared_preferences` |
| **Localization** | `flutter_localizations`, `intl` (English & Arabic RTL) |
| **Branding & Icons** | `flutter_native_splash`, `flutter_launcher_icons`, `cupertino_icons` |

---

## Getting Started

### Prerequisites
- Flutter SDK (`^3.12.2` Dart constraint)
- Android Studio / VS Code with an Android Emulator or physical device

### Setup
1. **Clone the repository:**
   ```bash
   git clone https://github.com/M-Twakl/Retail_Store.git
   cd Retail_Store
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the app:**
   ```bash
   flutter run
   ```

### Demo Credentials
On the **Sign In** screen, tap **Use Demo** or enter:
- **Username:** `emilys`
- **Password:** `emilyspass`

You can also create a new account via **Sign Up**—new accounts are persisted locally so you can sign back in anytime.

---

## Testing & Git Workflow

Run static analysis and unit/widget tests (`PriceHelper` deterministic pricing and `SplashScreen` + `GetIt` boot smoke test):

```bash
flutter analyze
flutter test
```

Development followed a milestone-based feature-branch workflow (`feat/core-architecture`, `feat/theme-localization`, `feat/splash-onboarding-auth`, `feat/catalog-product-details`, `feat/cart-orders`, `feat/profile-settings`, `feat/dependency-injection`, `feat/profile-avatar`, `feat/app-launcher-icon`) merged into `master` with conventional commits.

---

## License

This project is open for portfolio and educational review.
