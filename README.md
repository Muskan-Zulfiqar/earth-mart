<div align="center">

# Earth Mart

### A fresh, friendly grocery shopping experience — built with Flutter.

Earth Mart is a grocery app concept currently focused on a polished customer home screen. It demonstrates a feature-first Flutter structure, Provider state management, and local sample data behind a repository.

[![Flutter](https://img.shields.io/badge/Flutter-app-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14.3%2B-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Provider](https://img.shields.io/badge/State-Provider-2E7D32)](https://pub.dev/packages/provider)
[![Material 3](https://img.shields.io/badge/UI-Material%203-6750A4)](https://m3.material.io/)
[![Status](https://img.shields.io/badge/Status-In%20development-orange)](#roadmap)

[Features](#features) · [Screenshots](#screenshots) · [Architecture](#architecture) · [API and data](#api-and-data) · [Getting started](#getting-started)

</div>

---

## Overview

Earth Mart is an in-progress Flutter application for browsing grocery products. The current build delivers the customer home experience with sample products; authentication, checkout, backend services, and the rider experience are future work.

## Features

### Implemented

- Customer home screen with promotional banner and product sections
- Sample grocery catalog grouped by category
- Category selection to filter products
- Text and voice search, combined with category and PKR price filters
- Responsive product grid that adapts to available screen width
- Loading, error, empty, and retry states for the product section
- Material 3 theme and reusable category, product, and section widgets

### Planned

- Product details and favorites
- Cart, checkout, and order tracking
- Customer and rider accounts with role-based experiences
- Remote catalog and order services
- Rider requests, delivery progress, maps, and cash collection

> **Current scope:** Search and product filters are functional. Shopping actions and bottom navigation are UI elements only; their interactions are not implemented yet.

## Screenshots

Screenshots are not included in the repository yet. Once captured, add them under `docs/screenshots/` and embed them here. For example:

```markdown
![Earth Mart customer home screen](docs/screenshots/customer-home.png)
```

## Architecture

The code is organized by feature. The customer home feature owns its product model, provider, repository, screen, and reusable widgets.

```text
lib/
├── app.dart
├── main.dart
├── core/
│   └── theme/
│       └── app_theme.dart
└── customer/
    └── home/
        ├── data/
        │   ├── category_repository.dart
        │   └── product_repository.dart
        ├── models/
        │   ├── category.dart
        │   └── product.dart
        ├── providers/
        │   └── home_product_provider.dart
        ├── screens/
        │   └── home_screen.dart
        └── widgets/
            ├── category_chip.dart
            ├── category_section.dart
            ├── category_tile.dart
            ├── delivery_address_card.dart
            ├── filter_sheet.dart
            ├── filter_sheet_controls.dart
            ├── home_header.dart
            ├── home_search_bar.dart
            ├── product_card.dart
            ├── promo_banner.dart
            ├── promo_banner_content.dart
            └── section_header.dart
```

### Data flow

```mermaid
flowchart LR
    U["Home screen and widgets"] -->|"watch / read"| P["HomeProductProvider"]
    P -->|"fetchProducts()"| R["ProductRepository"]
    R --> D["Local sample products"]
    P -->|"notifyListeners()"| U
    R -. "possible future data source" .-> B["Remote backend"]
```

`HomeProductProvider` owns loading, text-search, category, and price-filter state. The repository currently returns local sample products synchronously; the remote backend is not implemented.

## API and data

### Remote API

There is no HTTP or Firebase API in the current app, so there are no endpoints, credentials, or backend setup steps required. The repository is the local data boundary intended to make a future data-source change easier.

### Local product repository

`ProductRepository.fetchProducts()` returns the sample catalog used by `HomeProductProvider`.

```dart
class ProductRepository {
  const ProductRepository();

  List<Product> fetchProducts();
}
```

Each `Product` contains:

| Field | Type | Description |
|---|---|---|
| `id` | `String` | Stable product identifier |
| `name` | `String` | Display name |
| `category` | `String` | Category label used by the home-screen filter |
| `price` | `double` | Sample product price in PKR |
| `unit` | `String` | Package or quantity label |
| `icon` | `IconData` | Fallback icon when the product image cannot load |
| `imageAsset` | `String` | Bundled product image path |

The provider exposes the currently filtered products, available categories, selected category, loading state, and any user-facing error message.

## Tech stack

| Area | Technology |
|---|---|
| Framework | Flutter |
| Language | Dart (`^3.14.3`) |
| UI | Material 3 |
| State management | Provider (`ChangeNotifier`) |
| Voice search | `speech_to_text` |
| Data | Local sample data through `ProductRepository` |
| Tests | `flutter_test` |

## Getting started

### Prerequisites

- Flutter SDK with Dart `3.14.3` or later in the `3.x` series
- Android Studio and an Android SDK, or Xcode for iOS development
- An emulator/simulator or a connected device

Check your local setup with:

```bash
flutter doctor
```

### Install and run

```bash
git clone https://github.com/Muskan-Zulfiqar/earth-mart.git
cd earth-mart
flutter pub get
flutter run
```

To select a specific connected device:

```bash
flutter devices
flutter run -d <device-id>
```

### Analyze and test

```bash
flutter analyze
flutter test
```

## Roadmap

- [x] Flutter app shell, theme, and Provider setup
- [x] Customer home screen backed by local sample products
- [x] Category filtering and responsive product grid
- [ ] Functional search and product details
- [ ] Favorites, cart, and checkout
- [ ] Authentication and customer/rider roles
- [ ] Remote product and order data
- [ ] Rider delivery workflow
- [ ] Add app screenshots and expand automated tests

## Author

**Muskan Zulfiqar** · [GitHub](https://github.com/Muskan-Zulfiqar)
