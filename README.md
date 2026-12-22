<p align="center">
  <img src="assets/images/app_icon.png" alt="Retail Store App Icon" width="96" />
</p>

<h1 align="center">Retail Store — Flutter E-Commerce & Grocery Delivery App</h1>

A live, production-structured **Flutter** e-commerce and grocery delivery application built with **Clean Architecture**, **BLoC/Cubit** state management, **GetIt** dependency injection, and dual **REST API** integration (**DummyJSON** + **TheMealDB**).

Designed with a focus on scalability, maintainability, and polished user experience—supporting **Light & Dark themes**, **English & Arabic (RTL)** localization, persistent local storage, and custom Android adaptive launcher icons.

---

## Demo & Screenshots

### App Demo
> *Add your 30–40s screen recording here (on GitHub, drag and drop your `.mp4` file directly into the README editor to embed a playable video).*

<!-- Replace with your GitHub-hosted video URL or local GIF:
![App Demo](assets/screenshots/demo.gif)
-->

### Screenshots

| Sign In | Home (Shop) | Explore & Search | Product Details |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/signin.png" width="180" /> | <img src="assets/screenshots/home.png" width="180" /> | <img src="assets/screenshots/explore.png" width="180" /> | <img src="assets/screenshots/product_details.png" width="180" /> |

| Cart | Orders | Profile (Dark Mode) | Arabic (RTL) |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/cart.png" width="180" /> | <img src="assets/screenshots/orders.png" width="180" /> | <img src="assets/screenshots/profile_dark.png" width="180" /> | <img src="assets/screenshots/home_ar_rtl.png" width="180" /> |

---

## Key Features

### Authentication & Session Management
* **Splash & Auto-Login:** Branded splash screen (`SplashScreen`) checks cached session credentials on startup and routes directly to the home experience or onboarding.
* **Sign In & Sign Up:** Form-validated authentication powered by **DummyJSON** (`/auth/login`, `/users/add`) with Bearer-token injection via `Dio` interceptors and local fallback persistence for newly registered accounts.
* **One-Tap Demo Access:** Built-in **Use Demo** action on the Sign In screen (`emilys` / `emilyspass`) for quick evaluation.

### Live Catalog, Search & Product Details
* **Dynamic Home & Categories:** Real-time food categories and popular deals fetched from **TheMealDB** (`/categories.php`, `/filter.php`).
* **Live Search & Category Filtering:** Instant product search (`/search.php`) and dedicated category product grids.
* **Product Details Screen:** Hero image transition, deterministic unit pricing, full product descriptions (`/lookup.php`), quantity selector, persistent favorite toggling, and direct **Add To Cart** integration.

### Cart & Order Lifecycle
* **Interactive Shopping Cart:** Add/remove items, adjust quantities, swipe-to-dismiss, live subtotal calculation, and cart badge count on the bottom navigation bar.
* **Local Persistence + API Sync:** Cart items persist across restarts via `shared_preferences` and sync to DummyJSON (`/carts/add`).
* **Order Management:** Checkout converts the cart into a live order under the **Ongoing** tab with actions to **Mark Delivered** or **Cancel**, automatically moving completed/cancelled orders to **History**.

### Profile, Theming & Localization
* **Profile Management:** Displays user avatar (with realistic portrait fallback), name, and email; supports **Edit Profile** (`PUT /users/{id}` + local update), **Change Password**, **Notifications** toggle, and **Logout**.
* **Light & Dark Mode:** Instant theme switching persisted via `ThemeCubit` and `shared_preferences`.
* **Bilingual (EN / AR) with RTL:** Full English and Arabic localization (`AppLocalizations` + `LocaleCubit`) with automatic RTL layout mirroring.

---

## Architecture & Tech Stack

This project follows **Clean Architecture** principles, separating concerns into `data`, `domain`, and `presentation` layers per feature, coordinated by a shared `core` module.

| Layer / Concern | Technology |
| :--- | :--- |
| **Framework** | Flutter (Dart SDK `^3.12.2`) |
| **State Management** | `flutter_bloc` (`Cubit`) + `equatable` |
| **Dependency Injection** | `get_it` (`lib/core/di/injection_container.dart`) |
| **Networking** | `dio` (separate DummyJSON & TheMealDB clients + auth interceptor) |
| **Local Storage** | `shared_preferences` (`LocalStorageService`) |
| **Localization** | `flutter_localizations` + `intl` (English & Arabic RTL) |
| **Branding & Icons** | `flutter_native_splash` + `flutter_launcher_icons` |

---

## Project Structure

```text
lib/
├── main.dart
├── core/
│   ├── constants/        # API endpoints, storage keys, asset paths
│   ├── di/               # GetIt service locator setup
│   ├── error/            # Custom exceptions & failure classes
│   ├── localization/     # AppLocalizations (EN / AR) & LocaleCubit
│   ├── network/          # DioClient & AuthInterceptor
│   ├── storage/          # LocalStorageService (SharedPreferences wrapper)
│   ├── theme/            # AppColors, AppTextStyles, AppTheme (Light/Dark), ThemeCubit
│   ├── utils/            # PriceHelper & form Validators
│   └── widgets/          # Shared AppButton, AppOutlinedButton, AppFormField, NetworkImageWithFallback
└── features/
    ├── splash/           # Session check & startup routing
    ├── onboarding/       # Welcome flow
    ├── auth/             # Login, Sign Up, session persistence
    ├── home_navigator/   # 5-tab BottomNavigationBar shell with cart badge
    ├── catalog/          # Home, Categories, Search, Category Products, Product Details
    ├── cart/             # Persistent cart & DummyJSON sync
    ├── orders/           # Ongoing & History order lifecycle
    └── profile/          # User profile, theme/language settings, logout
```

---

## API Integration

* **DummyJSON (`https://dummyjson.com`)**
  * `POST /auth/login` — User authentication (JWT access & refresh tokens)
  * `POST /users/add` — User registration simulation
  * `GET /auth/me` & `PUT /users/{id}` — Profile retrieval and updates
  * `POST /carts/add` — Remote cart synchronization
* **TheMealDB (`https://www.themealdb.com/api/json/v1/1`)**
  * `GET /categories.php` — Product categories
  * `GET /filter.php?c={category}` — Products by category
  * `GET /search.php?s={query}` — Live product search
  * `GET /lookup.php?i={id}` — Full product details & descriptions

---

## Getting Started

### Prerequisites
* Flutter SDK (`3.12+` Dart SDK)
* Android Studio / VS Code with an Android Emulator or physical device

### Installation & Run
```bash
# 1. Clone the repository
git clone <repository-url>
cd first_iti_project

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

### Demo Credentials
On the **Sign In** screen, tap **Use Demo** or enter:
* **Username:** `emilys`
* **Password:** `emilyspass`

You can also create a new account via **Sign Up**—new accounts are persisted locally so you can sign back in anytime.

---

## Quality & Testing

Run static analysis and unit/widget tests:
```bash
flutter analyze
flutter test
```

---

## Git Workflow

Development was structured into clean, milestone-based feature branches merged into `master` using conventional commits (`feat`, `fix`, `refactor`, `revert`, `docs`):
* `feat/core-architecture` — Core networking, storage, error handling, and shared widgets
* `feat/theme-localization` — Light/Dark `ThemeData` and English/Arabic RTL support
* `feat/splash-onboarding-auth` — Splash session routing and DummyJSON + local auth
* `feat/catalog-product-details` — TheMealDB catalog, search, and Product Details screen
* `feat/cart-orders` — Persistent Cart and Ongoing/History Orders
* `feat/profile-settings` — Profile management, settings, and navigation shell
* `feat/dependency-injection` — `GetIt` service locator integration
* `feat/profile-avatar` & `feat/app-launcher-icon` — Custom user avatar and Android adaptive launcher icons
