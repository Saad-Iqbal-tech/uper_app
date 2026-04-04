# Uber Clone - Setup & Installation Guide

## 📋 Prerequisites

Before you start, ensure you have:

- **Flutter SDK** 3.0.0 or higher - [Download Flutter](https://flutter.dev/docs/get-started/install)
- **Dart SDK** 3.0.0 or higher (comes with Flutter)
- **Git** - [Download Git](https://git-scm.com/)
- **Android Studio** or **Xcode** (for running on devices/emulators)

## ✅ Verify Installation

```bash
flutter --version
dart --version
```

## 📥 Getting Started with This Project

### Step 1: Extract the Project

Extract the `uber_clone` folder to your desired location:
```bash
unzip uber_clone.zip
cd uber_clone
```

### Step 2: Get Dependencies

```bash
flutter pub get
```

This will download all required packages from `pubspec.yaml`

### Step 3: Run the App

**On Android Emulator:**
```bash
flutter run -d emulator-5554
```

**On iOS Simulator (Mac only):**
```bash
flutter run -d ios
```

**On Physical Device:**
1. Connect your device via USB
2. Enable Developer Mode on your device
3. Run: `flutter run`

**On Chrome (Web):**
```bash
flutter run -d chrome
```

## 🛠️ Project Structure Explained

```
uber_clone/
│
├── lib/                          # Main application code
│   ├── main.dart                # Entry point of the app
│   ├── models/
│   │   └── models.dart          # Data classes (User, Location, Ride, Driver)
│   ├── providers/               # State management (Provider package)
│   │   ├── auth_provider.dart   # Authentication logic
│   │   ├── location_provider.dart # Location handling
│   │   └── ride_provider.dart   # Ride booking logic
│   └── screens/                 # UI Screens
│       ├── splash/
│       │   └── splash_screen.dart
│       ├── auth/
│       │   ├── login_screen.dart
│       │   └── signup_screen.dart
│       └── home/
│           ├── home_screen.dart
│           ├── home_tab.dart
│           ├── rides_tab.dart
│           ├── wallet_tab.dart
│           └── profile_tab.dart
│
├── assets/                      # Static assets (images, icons, logos)
│   ├── images/                  # App images and illustrations
│   ├── icons/                   # Custom icons
│   ├── logos/                   # App logos and branding
│   └── fonts/                   # Custom fonts (if needed)
│
├── pubspec.yaml                # Project configuration & dependencies
├── pubspec.lock                # Locked versions (auto-generated)
├── analysis_options.yaml       # Code analysis rules
├── README.md                   # Project documentation
└── .gitignore                  # Git ignore rules
```

## 🔧 Common Commands

### Clean Project
```bash
flutter clean
flutter pub get
```

### Run Tests
```bash
flutter test
```

### Analyze Code
```bash
flutter analyze
```

### Format Code
```bash
dart format lib/
```

### Build APK (Android Release)
```bash
flutter build apk --release
```

### Build App Bundle (Android Google Play)
```bash
flutter build appbundle --release
```

### Build iOS App
```bash
flutter build ios --release
```

## 🚀 Running on Emulators

### Android Emulator

1. Open Android Studio
2. Go to AVD Manager → Create Virtual Device
3. Run the emulator
4. In terminal: `flutter run`

### iOS Simulator (Mac only)

1. Open Xcode
2. Xcode → Preferences → Locations
3. Set Command Line Tools to Xcode version
4. Run: `open -a Simulator`
5. In terminal: `flutter run -d ios`

## 📱 Running on Physical Device

### Android Device
1. Enable USB Debugging
   - Settings → Developer Options → USB Debugging (ON)
2. Connect device via USB
3. Run: `flutter run`

### iOS Device
1. Connect device to Mac via USB
2. Select "Trust This Computer" on device
3. Run: `flutter run`

## 🔐 Understanding the App Flow

### 1. **Splash Screen (splash_screen.dart)**
   - Animated intro screen
   - Checks if user is authenticated
   - Redirects to Login or Home

### 2. **Authentication Screens**
   - **Login** (login_screen.dart) - Sign in with email/password
   - **Sign Up** (signup_screen.dart) - Create new account

### 3. **Home Screen (home_screen.dart)**
   - Bottom navigation with 4 tabs
   - Uses Tab Screens for each section

### 4. **Tab Screens**
   - **Home Tab** - Ride types, quick access, pricing
   - **Rides Tab** - Ride history and status
   - **Wallet Tab** - Balance, payments, transactions
   - **Profile Tab** - User info, settings, preferences

## 📊 State Management (Provider Package)

### AuthProvider
Manages:
- User login/signup
- Profile updates
- Sign out functionality

Usage:
```dart
Consumer<AuthProvider>(
  builder: (context, authProvider, child) {
    final user = authProvider.currentUser;
    // Use user data
  },
)
```

### LocationProvider
Manages:
- Current location
- Pickup/dropoff locations
- Location search

### RideProvider
Manages:
- Current ride
- Ride history
- Available drivers
- Ride status

## 🎨 Customization Guide

### Change App Colors

Edit `lib/main.dart`, in the `theme` property:
```dart
ColorScheme.fromSeed(
  seedColor: const Color(0xFF000000), // Change this hex color
  brightness: Brightness.light,
)
```

### Change App Name

1. **Android**: `android/app/src/main/AndroidManifest.xml`
   ```xml
   <application android:label="Your App Name">
   ```

2. **iOS**: `ios/Runner/Info.plist`
   ```xml
   <key>CFBundleName</key>
   <string>Your App Name</string>
   ```

### Change App Icon

1. **Android**: Replace `android/app/src/main/res/mipmap-*/ic_launcher.png`
2. **iOS**: Replace images in `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

## ⚙️ Project Configuration

### pubspec.yaml
Contains all dependencies and assets configuration.

Key sections:
- **version**: App version (1.0.0+1)
- **environment**: Required Flutter/Dart versions
- **dependencies**: Required packages
- **dev_dependencies**: Development tools
- **flutter**: Asset and font configuration

## 🐛 Troubleshooting

### Error: "flutter command not found"
- Add Flutter SDK to PATH
- Run: `export PATH="$PATH:`flutter/bin`"`

### Error: "Gradle build failed"
```bash
cd android
./gradlew clean
cd ..
flutter pub get
flutter run
```

### Error: "No devices found"
```bash
flutter devices
flutter emulators --launch Pixel_3_API_30
flutter run -d emulator-5554
```

### Error: "CocoaPods requires Ruby >= 2.2.0"
```bash
sudo gem install cocoapods
cd ios
pod install
cd ..
```

### Error: "Package not found"
```bash
flutter clean
flutter pub get
flutter pub cache clean
```

## 📝 Code Style Guidelines

This project follows:
- **Dart Style Guide**: https://dart.dev/guides/language/effective-dart/style
- **Flutter Best Practices**: https://flutter.dev/docs/testing/best-practices
- **Provider Package**: https://pub.dev/packages/provider

Key practices:
- Use `const` constructors
- Meaningful variable names
- Document complex logic
- Keep methods small and focused

## 🚀 Next Steps for Development

1. **Set up Backend**
   - Replace mock data in providers with API calls
   - Implement real authentication
   - Set up database

2. **Add Real Location Services**
   - Integrate Google Maps
   - Implement GPS tracking
   - Real location search

3. **Payment Integration**
   - Add Stripe/PayPal integration
   - Implement wallet system
   - Transaction history

4. **Push Notifications**
   - Firebase Cloud Messaging
   - Ride updates
   - Payment confirmations

5. **Testing**
   - Unit tests for providers
   - Widget tests for screens
   - Integration tests

## 📚 Useful Resources

- **Flutter Documentation**: https://flutter.dev/docs
- **Dart Documentation**: https://dart.dev/guides
- **Provider Package**: https://pub.dev/packages/provider
- **Material Design**: https://material.io/design
- **Flutter Community**: https://flutter.dev/community

## 💡 Tips & Tricks

1. **Hot Reload**: Press `r` in terminal to reload changes instantly
2. **Hot Restart**: Press `R` to fully restart the app
3. **Debug Mode**: Run with `flutter run` for debugging
4. **Profile Mode**: Run with `flutter run --profile` for performance testing
5. **Release Mode**: Run with `flutter run --release` for final builds

## 📞 Getting Help

If you encounter issues:

1. Check the [Flutter Troubleshooting Guide](https://flutter.dev/docs/testing/troubleshooting)
2. Search [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
3. Visit [Flutter GitHub Issues](https://github.com/flutter/flutter/issues)
4. Check [Flutter Community](https://flutter.dev/community)

## ✨ You're All Set!

The app is ready to run! Start with the basic setup and gradually customize it for your needs.

**Happy coding! 🎉**
