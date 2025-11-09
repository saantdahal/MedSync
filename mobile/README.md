# MedSync+ Mobile App

<p align="center">
  <img src="assets/images/logo.png" alt="MedSync+ Mobile Logo" width="200"/>
</p>

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/firebase-ffca28?style=for-the-badge&logo=firebase&logoColor=black)

A Flutter mobile application for MedSync+ — Smart Medicine Inventory & Donation Platform. This app helps users manage their medicine inventory, receive expiry alerts, and donate surplus medicines to those in need.

## 📱 Features

- **Medicine Inventory Management**: Track your medicines with expiry dates
- **Barcode Scanning**: Quick medicine addition through barcode scanning
- **Push Notifications**: Timely reminders for medicine expiry
- **Donation System**: Connect with health posts and NGOs for medicine donations
- **Maps Integration**: Find nearby pharmacies and donation centers
- **Multi-language Support**: English and Nepali localization
- **Offline Support**: Basic functionality works offline
- **Secure Storage**: Protected user data with encrypted storage

## 🏗️ Architecture

This project follows **Clean Architecture** principles with:

- **BLoC Pattern** for state management
- **Dependency Injection** using GetIt & Injectable
- **Repository Pattern** for data layer
- **Retrofit** for API communications
- **Go Router** for navigation
- **Shared/Common Layer** for reusable utilities, widgets, and extensions
- **Comprehensive Logging & Error Handling** with custom logger and error boundaries
- **Unit & Integration Testing** structure for robust testing

### Project Structure

```
lib/
├── app.dart                 # Main app widget
├── main.dart                # App entry point with error handling setup
├── config/                  # Configuration files
├── core/                    # Core business logic
│   ├── constants/           # App constants
│   ├── di/                  # Dependency injection
│   ├── network/             # Network layer
│   ├── routes/              # App routes
│   ├── services/            # Core services
│   └── theme/               # Theme configuration
├── features/                # Feature-based modules
│   ├── auth/                # Authentication feature
│   ├── home/                # Home feature
│   └── splash/              # Splash screen feature
└── shared/                  # Shared/common layer
    ├── extensions/          # Dart extensions
    ├── utils/               # Utility classes (logger, error handler)
    └── widgets/             # Reusable widgets

test/
├── unit/                    # Unit tests
├── integration/             # Integration tests
└── widget_test.dart         # Widget tests
```

## 📦 Key Packages Used

### Core Dependencies

- **flutter_bloc**: `^9.1.1` - State management
- **get_it**: `^7.7.0` - Service locator
- **injectable**: `^2.1.0` - Dependency injection
- **go_router**: `^14.2.8` - Declarative routing

### Networking & API

- **dio**: `^5.7.0` - HTTP client
- **retrofit**: `^4.4.1` - Type-safe API client
- **pretty_dio_logger**: `^1.4.0` - Request/response logging

### UI & UX

- **flutter_screenutil**: `^5.9.3` - Responsive UI
- **cached_network_image**: `^3.2.0` - Image caching
- **loading_animation_widget**: `^1.2.0` - Loading animations
- **flutter_svg**: `^2.2.1` - SVG support

### Localization

- **easy_localization**: `^3.0.7` - Internationalization
- **flutter_localizations**: SDK - Flutter localization

### Firebase & Notifications

- **firebase_core**: `^4.1.1` - Firebase core
- **firebase_messaging**: `^16.0.2` - Push notifications
- **flutter_local_notifications**: `^17.2.3` - Local notifications

### Storage & Security

- **shared_preferences**: `^2.3.2` - Key-value storage
- **flutter_secure_storage**: `^9.2.2` - Secure storage
- **flutter_dotenv**: `^6.0.0` - Environment variables

### Utilities

- **email_validator**: `^2.0.1` - Email validation
- **equatable**: `^2.0.5` - Value equality
- **signalr_netcore**: `^1.4.4` - Real-time communication
- **json_annotation**: `^4.8.1` - JSON serialization
- **logger**: `^2.4.0` - Logging utility

### Development Tools

- **build_runner**: `^2.4.13` - Code generation
- **json_serializable**: `^6.8.0` - JSON serialization generator
- **injectable_generator**: `^2.6.2` - DI code generator
- **retrofit_generator**: `^9.1.2` - API client generator
- **flutter_flavorizr**: `^2.2.3` - Flavor configuration
- **flutter_launcher_icons**: `^0.14.1` - App icon generation

## 🧪 Testing

This project includes comprehensive testing setup with unit and integration tests.

### Testing Structure

- **Unit Tests** (`test/unit/`): Test individual functions, classes, and utilities
- **Integration Tests** (`test/integration/`): Test complete app workflows and interactions
- **Widget Tests** (`test/widget_test.dart`): Test UI components

### Running Tests

```bash
# Run all tests
flutter test

# Run unit tests only
flutter test test/unit/

# Run integration tests
flutter test test/integration/

# Run with coverage
flutter test --coverage
```

### Testing Dependencies

- **flutter_test**: SDK - Flutter testing framework
- **mockito**: `^5.4.4` - Mocking framework for unit tests
- **integration_test**: SDK - Integration testing

## 🚀 Getting Started

### Prerequisites

Before running this project, ensure you have:

- **Flutter SDK** (>=3.5.2) - [Install Flutter](https://flutter.dev/docs/get-started/install)
- **Android Studio** or **VS Code** with Flutter extensions
- **Android SDK** (for Android development)
- **Xcode** (for iOS development - macOS only)
- **Git** - [Install Git](https://git-scm.com/downloads)

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/saantdahal/MedSyncPlus.git
   cd MedSyncPlus/mobile
   ```

2. **Install Flutter dependencies**

   ```bash
   flutter pub get
   ```

3. **Generate code (for dependency injection, API clients, etc.)**

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Set up environment variables**

   Create a `.env` file in the root of the mobile directory:

   ```env
   API_BASE_URL=http://localhost:3000/api
   GOOGLE_MAPS_API_KEY=your_google_maps_api_key
   FIREBASE_API_KEY=your_firebase_api_key
   ```

5. **Configure Firebase**

   - Add your `google-services.json` (Android) to `android/app/`
   - Add your `GoogleService-Info.plist` (iOS) to `ios/Runner/`

6. **Generate app icons**
   ```bash
   flutter pub run flutter_launcher_icons
   ```

### Running the App

#### Development Environment

```bash
# Run in development mode
flutter run --flavor development --target lib/main_development.dart

# Or using the shortcut
flutter run --flavor development -t lib/main_development.dart
```

#### Production Environment

```bash
# Run in production mode
flutter run --flavor production --target lib/main_production.dart

# Or using the shortcut
flutter run --flavor production -t lib/main_production.dart
```

#### Build Release APK

```bash
# Development flavor
flutter build apk --flavor development --target lib/main_development.dart

# Production flavor
flutter build apk --flavor production --target lib/main_production.dart
```

#### Build for iOS

```bash
# Development flavor
flutter build ios --flavor development --target lib/main_development.dart

# Production flavor
flutter build ios --flavor production --target lib/main_production.dart
```

## 📁 Project Structure

```
mobile/
├── android/                    # Android-specific files
├── ios/                       # iOS-specific files
├── lib/
│   └── config               # App configuration
│       └── app
│           ├── app_config.dart
│       └── environment
│           ├── env_config.dart
│           ├── flavor_config.dart
│       └── localization
│           ├── locale_keys.dart
│           ├── localization_helper.dart
│           ├── localization_service.dart
│   └── core                 # Core functionality
│       └── constants
│           ├── constants.dart
│           ├── images.dart
│       └── di               # Dependency injection setup
│           ├── dependency_injection.config.dart
│           ├── dependency_injection.dart
│       └── easy_localization
│       └── network          # Network configuration
│           └── api
│               ├── api_handler.dart
│               ├── api_handler.g.dart
│           └── exceptions
│               ├── api_exceptions.dart
│           └── interceptors
│               ├── auth_interceptors.dart
│               ├── error_interceptors.dart
│       └── routes           # App routing
│           ├── app_routes.dart
│           ├── router_configuration.dart
│       └── services         # Core services
│           ├── theme_service.dart
│       └── theme            # App theming
│           ├── button_theme.dart
│           ├── colors.dart
│           ├── custom_theme.dart
│           ├── text_color.dart
│           ├── text_style.dart
│           ├── theme_variables.dart
│   └── features             # Feature modules
│       └── auth             # Authentication feature
│           └── data         # Data layer
│               └── mappers
│                   ├── user_mapper.dart
│               └── models
│                   ├── user_model.dart
│                   ├── user_model.g.dart
│               └── repositories
│                   ├── user_repository_impl.dart
│           └── domain       # Domain layer
│               └── entities
│                   ├── user_entity.dart
│               └── repositories
│                   ├── user_repository.dart
│               └── usecases # Business logic
│                   ├── create_new_user.dart
│                   ├── get_all_users.dart
│           └── presentation # Presentation layer
│               └── bloc
│               └── pages
│               └── widgets
│       └── home             # Home feature
│           └── data         # Data layer
│               └── mappers
│                   ├── language_mapper.dart
│               └── models
│                   ├── language_model.dart
│               └── repositories
│                   ├── language_repository_impl.dart
│           └── domain       # Domain layer
│               └── entities
│                   ├── language_entity.dart
│               └── repositories
│                   ├── language_repository.dart
│               └── usecases # Business logic
│                   ├── get_current_language.dart
│                   ├── save_language.dart
│           └── presentation # Presentation layer
│               └── bloc
│                   ├── home_bloc.dart
│                   ├── home_event.dart
│                   ├── home_state.dart
│               └── pages
│                   ├── home_page.dart
│               └── widgets
│       └── splash           # Splash feature
│           └── data         # Data layer
│               └── mappers
│                   ├── splash_mapper.dart
│               └── models
│                   ├── splash_model.dart
│               └── repositories
│                   ├── splash_repository_impl.dart
│           └── domain       # Domain layer
│               └── entities
│                   ├── splash_entity.dart
│               └── repositories
│                   ├── splash_repository.dart
│               └── usecases # Business logic
│                   ├── load_splash.dart
│           └── presentation # Presentation layer
│               └── bloc
│                   ├── splash_bloc.dart
│                   ├── splash_event.dart
│                   ├── splash_state.dart
│               └── pages
│                   ├── splash_page.dart
│               └── widgets
│   ├── app.dart               # Main app widget
│   ├── flavors.dart           # Flavor configuration
│   ├── main_development.dart  # Development flavor entry
│   ├── main_production.dart   # Production flavor entry
│   └── main.dart              # Default main entry point
├── assets/
│   ├── icons/              # App icons
│   ├── images/             # Image assets
│   └── translations/       # Localization files
│       ├── en.json         # English translations
│       └── ne.json         # Nepali translations
├── test/                   # Unit and widget tests
├── pubspec.yaml           # Dependencies and project config
├── flavorizr.yaml         # Flavor configuration
├── flutter_launcher_icons.yaml # Icon generation config
└── .env                   # Environment variables
```

## 🌟 App Flavors

This app supports multiple build flavors:

### Development Flavor

- **App Name**: MedSyncPlus Dev
- **Bundle ID**: com.medsyncplus.dev
- **Purpose**: Development and testing
- **API**: Development server

### Production Flavor

- **App Name**: MedSyncPlus
- **Bundle ID**: com.medsyncplus
- **Purpose**: Production release
- **API**: Production server

## 🌍 Localization

The app supports multiple languages:

- **English** (en): Default language
- **Nepali** (ne): Local language support

To add new translations:

1. Add new JSON files in `assets/translations/`
2. Update the `supportedLocales` in localization config
3. Run `flutter pub get` to regenerate

## 🔧 Development Workflow

### Code Generation

When you modify models, API clients, or dependency injection:

```bash
# Watch for changes and regenerate automatically
dart run build_runner watch --delete-conflicting-outputs

# One-time generation
dart run build_runner build --delete-conflicting-outputs
```

### Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/widget_test.dart
```

### Code Analysis

```bash
# Analyze code
flutter analyze

# Format code
dart format .
```

## 🚀 Deployment

### Android Deployment

1. **Build signed APK**

   ```bash
   flutter build apk --release --flavor production -t lib/main_production.dart
   ```

2. **Build App Bundle (recommended for Play Store)**
   ```bash
   flutter build appbundle --release --flavor production -t lib/main_production.dart
   ```

### iOS Deployment

1. **Build for iOS**

   ```bash
   flutter build ios --release --flavor production -t lib/main_production.dart
   ```

2. **Archive in Xcode** and submit to App Store

## 🐛 Troubleshooting

### Common Issues

1. **Build errors after adding new packages**

   ```bash
   flutter clean
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```

2. **Firebase configuration issues**

   - Ensure `google-services.json` and `GoogleService-Info.plist` are properly placed
   - Verify package names match in Firebase console

3. **Flavor build issues**

   ```bash
   flutter clean
   flutter pub get
   flutter pub run flutter_flavorizr
   ```

4. **Icon generation issues**
   ```bash
   flutter pub run flutter_launcher_icons
   ```

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides)
- [Firebase Flutter Setup](https://firebase.google.com/docs/flutter/setup)
- [BLoC Pattern Documentation](https://bloclibrary.dev/)

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Run tests (`flutter test`)
4. Commit your changes (`git commit -m 'Add amazing feature'`)
5. Push to the branch (`git push origin feature/amazing-feature`)
6. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the main project LICENSE file for details.

## 📧 Contact

**Santosh Dahal**

- Email: dev@santoshdahal.info.np
- GitHub: [@saantdahal](https://github.com/saantdahal)

---

Made with ❤️ using Flutter
