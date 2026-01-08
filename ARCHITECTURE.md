# Flutter POS App - Clean Architecture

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

## Key Principles

### 1. Dependency Rule

- Dependencies point inward (from presentation → domain ← data)
- Domain layer is independent (pure Dart, no Flutter)
- Data and Presentation depend on Domain

### 2. Feature Organization

- **auth**: User authentication, login, logout
- **outlet**: Restaurant outlets, sections (dine-in, takeaway), tables/rooms
- **catalog**: Product catalog, categories, product management
- **menu**: Menu configuration, menu-product associations
- **order**: Order creation, order items, order lifecycle
- **payment**: Payment processing, payment methods
- **tax**: Tax configuration and calculation
- **pos**: POS user interface orchestration (combines other features)

### 3. Data Flow

```
UI → UseCase → Repository → DataSource → API/DB
                    ↓
                 Entity
                    ↓
                  Model
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK

### Installation

```bash
flutter pub get
```

### Run

```bash
flutter run
```

## Next Steps

1. **Implement State Management**: Add Provider, Bloc, or Riverpod
2. **Add API Integration**: Implement data sources with HTTP client
3. **Local Storage**: Add Hive or SQLite for offline support
4. **Dependency Injection**: Use get_it for DI
5. **Testing**: Add unit tests, widget tests, integration tests

## Architecture Benefits

✅ **Separation of Concerns**: Each layer has clear responsibilities  
✅ **Testability**: Easy to unit test business logic  
✅ **Maintainability**: Changes in one layer don't affect others  
✅ **Scalability**: Easy to add new features  
✅ **Team Collaboration**: Different teams can work on different features

## References

- [Clean Architecture by Uncle Bob](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Clean Architecture](https://resocoder.com/flutter-clean-architecture-tdd/)
