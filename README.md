# Uber Clone - Flutter App

A complete, production-ready Uber-like ride-sharing mobile application built with Flutter. This app features a clean, minimalist UI design with full authentication, ride booking, and payment management functionality.

## ✨ Features

✅ **Authentication System**
- User signup and login
- Profile management
- State management with Provider

✅ **Home Screen**
- Quick access to ride types
- User greeting with profile
- Recent locations

✅ **Ride Management**
- View ride history
- Ride status tracking
- Fare breakdown

✅ **Wallet & Payments**
- Wallet balance display
- Payment method management
- Transaction history
- Add money functionality

✅ **User Profile**
- Edit profile information
- View ride statistics
- Settings and preferences
- Sign out functionality

✅ **Modern UI/UX**
- Clean, minimalist design
- Responsive layouts
- Smooth transitions
- Professional typography

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── models.dart             # Data models (User, Location, Ride, etc.)
├── providers/
│   ├── auth_provider.dart      # Authentication logic
│   ├── location_provider.dart  # Location management
│   └── ride_provider.dart      # Ride booking logic
└── screens/
    ├── splash/
    │   └── splash_screen.dart
    ├── auth/
    │   ├── login_screen.dart
    │   └── signup_screen.dart
    └── home/
        ├── home_screen.dart
        ├── home_tab.dart
        ├── rides_tab.dart
        ├── wallet_tab.dart
        └── profile_tab.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter 3.0.0 or higher
- Dart 3.0.0 or higher
- Android Studio / Xcode (for running on device)

### Installation

1. **Extract the project folder**

2. **Navigate to the project directory**
```bash
cd uber_clone
```

3. **Install dependencies**
```bash
flutter pub get
```

4. **Run the app**
```bash
flutter run
```

## 📱 Running on Specific Devices

**Android:**
```bash
flutter run -d android
```

**iOS:**
```bash
flutter run -d ios
```

## 🔨 Building for Release

**Android APK:**
```bash
flutter build apk --release
```

**Android App Bundle:**
```bash
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

## 📦 Dependencies

- **provider** - State management
- **uuid** - Unique ID generation
- **intl** - Internationalization support

See `pubspec.yaml` for the complete dependency list.

## 🎨 Customization

### Changing Colors
Edit color values in `main.dart` theme configuration.

### Changing Fonts
Fonts are configured in `pubspec.yaml`. Uses Poppins font family.

### Adding New Features
1. Create new screens in `lib/screens/`
2. Create providers for state management
3. Add routes to `main.dart`

## 🔐 Security Notes

- This is a demo app using mock data
- For production, integrate with:
  - Real authentication backend
  - Real location services
  - Real payment processing
  - Real database

## 📝 API Integration Guide

Replace mock data in providers with actual API calls:

### AuthProvider
Update `signIn()` and `signUp()` methods to call your backend API

### LocationProvider
Update `searchLocations()` to call location service API

### RideProvider
Update `requestRide()` to call ride booking API

## 🐛 Troubleshooting

**Issue: Plugins not found**
```bash
flutter clean
flutter pub get
```

**Issue: Build cache issues**
```bash
flutter clean
flutter pub cache clean
flutter pub get
```

**Issue: Android build errors**
```bash
cd android
./gradlew clean
cd ..
flutter pub get
flutter run
```

## 🎯 Project Screens

1. **Splash Screen** - Animated app intro
2. **Login Screen** - Email/password authentication
3. **Sign Up Screen** - User registration
4. **Home Screen** - Main app with 4 tabs:
   - Home Tab - Ride types and quick access
   - Rides Tab - Ride history
   - Wallet Tab - Payment management
   - Profile Tab - User settings

## 📊 State Management

This project uses Provider for state management:
- **AuthProvider** - User authentication state
- **LocationProvider** - Location search and selection
- **RideProvider** - Ride booking and tracking

## 🚀 Performance Tips

- Use `const` constructors
- Implement image caching
- Use `ListView.builder()` for long lists
- Minimize widget rebuilds

## 📄 License

MIT License - Feel free to use for personal or commercial projects.

## 👨‍💻 Support

For issues and support, please create an issue in the repository.

---

**Ready to code?** The app is fully functional and ready to integrate with your backend!

Happy coding! 🎉
