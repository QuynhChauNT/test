# Flutter Point Of Sale (POS) App UI

![App Preview](https://user-images.githubusercontent.com/37796466/198330351-c51faaca-e14d-415d-971c-cd1f4d081a2e.png)

A modern and responsive Point of Sale (POS) application UI built with Flutter. This project demonstrates a clean and intuitive interface for restaurant order management systems.

## Features

- 🎯 Modern and responsive UI design
- 📱 Side navigation menu with animated selections
- 🍔 Food category filtering (Burger, Noodles, Drinks, Desserts)
- 🛒 Product grid view with images and pricing
- 💼 Order management system
- 🧾 Order summary with pricing calculations
- 🎨 Dark theme with accent colors

## Tech Stack

- Flutter SDK (>=2.17.6 <3.0.0)
- Material Design components
- Cupertino Icons

## Getting Started

### Prerequisites

- Flutter SDK installed on your machine
- A code editor (VS Code, Android Studio, etc.)
- Basic knowledge of Flutter/Dart

### Installation

1. Clone the repository

```bash
git clone https://github.com/yourusername/flutter-pos-app-ui.git
```

2. Navigate to project directory

```bash
cd flutter-pos-app-ui
```

3. Install dependencies

```bash
flutter pub get
```

4. Run the app

```bash
flutter run -d chrome
```

## Project Structure

This project follows **Feature-first + Clean Architecture** pattern for better scalability and maintainability.

```
lib/
├── main.dart                 # Entry point
├── app.dart                  # App configuration
│
├── core/                     # Shared/common code
│   ├── config/              # App configuration
│   ├── routing/             # Navigation/routing
│   ├── network/             # HTTP client, API config
│   ├── storage/             # Local storage (SharedPreferences, Hive)
│   ├── di/                  # Dependency Injection setup
│   ├── theme/               # App theme, colors, text styles
│   ├── utils/               # Utilities, helpers
│   ├── constants/           # App-wide constants
│   ├── widgets/             # Reusable widgets
│   ├── error/               # Error handling (Failures, Exceptions)
│   └── usecase/             # Base UseCase class
│
└── features/                # Feature modules
    ├── auth/                # Authentication
    ├── outlet/              # Outlets, sections, tables/rooms
    ├── catalog/             # Categories, products
    ├── menu/                # Menus, menu products
    ├── order/               # Orders, order items
    ├── payment/             # Payment methods, payments
    ├── tax/                 # Tax configuration
    └── pos/                 # POS UI orchestration
        └── presentation/    # POS UI only (no business logic)
            ├── pages/
            ├── widgets/
            └── providers/
```

## Feature Structure

Each feature follows Clean Architecture with 3 layers:

```
feature_name/
├── data/
│   ├── datasources/         # API calls, local DB
│   ├── models/              # Data models (extends entities)
│   └── repositories/        # Repository implementations
│
├── domain/
│   ├── entities/            # Business objects
│   ├── repositories/        # Repository interfaces
│   └── usecases/            # Business logic
│
└── presentation/
    ├── pages/               # Screens
    ├── widgets/             # Feature-specific widgets
    └── providers/           # State management (Provider/Bloc/Cubit)
```

## 📦 Dependencies

This project relies on the following packages. Add them to your `pubspec.yaml` file:

````yaml
dependencies:
  flutter:
    sdk: flutter

  # 1. UI Foundation (Fonts, Icons, Images)
  cached_network_image: ^3.4.1  # Cache images for smoother scrolling
  google_fonts: ^7.0.0          # Custom fonts (Poppins/Inter)
  ionicons: ^0.2.2              # High-quality icons

  # 2. UI Effects & UX (Beautification)
  shimmer: ^3.0.0               # Skeleton loading effect
  flutter_animate: ^4.5.0       # Smooth animations for widgets
  awesome_dialog: ^3.2.1        # Beautiful popup dialogs
  badges: ^3.1.2                # Notification count (e.g., Cart item count)

  # 3. Logic & Formatting
  intl: ^0.20.2                 # Currency & Date formatting

  # 4. Printing & PDF Module
  pdf: ^3.11.3                  # Generate PDF receipts
  printing: ^5.14.2             # Send printing commands to thermal printers


## 🚀 Quick Install

Để cài đặt toàn bộ thư viện cần thiết, hãy chạy 2 lệnh sau trong Terminal dự án:

```bash
# 1. Cài đặt nhóm Giao diện & Hiệu ứng (UI/UX)
flutter pub add cached_network_image google_fonts ionicons shimmer flutter_animate awesome_dialog badges

# 2. Cài đặt nhóm Chức năng & In ấn (Logic/Printing)
flutter pub add intl pdf printing



## UI Components

- Side Navigation Menu
- Category Tabs
- Product Cards
- Order Summary Panel
- Search Bar
- Custom Icons and Buttons

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is open source and available under the [MIT License](LICENSE).

## Acknowledgments

- Thanks to the Flutter team for the amazing framework
- Icons and images used in this project are for demonstration purposes only
````
