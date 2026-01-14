# EzGigs

A modern Flutter application for gig and freelance services, connecting service providers with clients seamlessly.

## 🚀 Features

- **User Authentication**: Secure sign-in with phone number and email options
- **Home Dashboard**: Personalized dashboard for users
- **Explore Services**: Browse and discover various services
- **User Profile**: Manage profile information and preferences
- **Responsive Design**: Beautiful UI with Material Design 3
- **State Management**: Efficient state management using Provider pattern

## 📱 Screens

<p align="center">
  <img src="https://github.com/user-attachments/assets/90be08ab-5f69-4b6e-8423-4768006d3041" width="180" style="margin: 5px;" />
  <img src="https://github.com/user-attachments/assets/fa5ea502-5863-4955-bb4e-bc71a2d0e068" width="180" style="margin: 5px;" />
  <img src="https://github.com/user-attachments/assets/648edf01-0b78-4f27-b713-703903e8c465" width="180" style="margin: 5px;" />
</p>

<p align="center">
  <img src="https://github.com/user-attachments/assets/a65f2177-0a9a-4550-b2d4-a1d02335cd27" width="180" style="margin: 5px;" />
  <img src="https://github.com/user-attachments/assets/bcd02874-32d5-4c16-877d-bbf13ec59964" width="180" style="margin: 5px;" />
</p>

### Screens Overview

| Feature | Screenshot |
|---------|------------|
| **Authentication** | <img src="https://github.com/user-attachments/assets/90be08ab-5f69-4b6e-8423-4768006d3041" width="120" /> |
| **Email Login** | <img src="https://github.com/user-attachments/assets/fa5ea502-5863-4955-bb4e-bc71a2d0e068" width="120" /> |
| **Home Dashboard** | <img src="https://github.com/user-attachments/assets/648edf01-0b78-4f27-b713-703903e8c465" width="120" /> |
| **Explore** | <img src="https://github.com/user-attachments/assets/a65f2177-0a9a-4550-b2d4-a1d02335cd27" width="120" /> |
| **Profile** | <img src="https://github.com/user-attachments/assets/bcd02874-32d5-4c16-877d-bbf13ec59964" width="120" /> |

- **Authentication**: Phone/Email based login system
- **Main Screen**: Bottom navigation with Home, Explore, and Profile tabs
- **Home**: User dashboard and quick actions
- **Explore**: Browse available services and gigs
- **Profile**: User profile management

## 🛠️ Tech Stack

- **Framework**: Flutter 3.10.1+
- **State Management**: Provider 6.1.5+
- **UI**: Material Design 3 with custom Jost font
- **HTTP**: HTTP client for API communication
- **Storage**: SharedPreferences for local data persistence
- **Phone Input**: International phone number input support

## 📦 Dependencies

### Core Dependencies
- `flutter`: Flutter SDK
- `provider`: State management solution
- `http`: HTTP client for API calls
- `shared_preferences`: Local data storage
- `intl_phone_number_input`: International phone number input
- `cupertino_icons`: iOS-style icons

### Development Dependencies
- `flutter_test`: Flutter testing framework
- `flutter_lints`: Recommended linting rules

## 🏗️ Project Structure

```
lib/
├── core/
│   ├── constant/
│   └── theme/
├── data/
├── providers/
│   ├── auth_provider.dart
│   ├── explore_provider.dart
│   ├── home_provider.dart
│   └── navigation_provider.dart
├── ui/
│   ├── screens/
│   │   ├── auth/
│   │   ├── explore/
│   │   ├── home/
│   │   ├── main/
│   │   └── profile/
│   └── widgets/
└── main.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (version 3.10.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- For iOS: Xcode (macOS only)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ezgigs
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Check Flutter setup**
   ```bash
   flutter doctor
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Platform-specific Setup

#### Android
- Ensure Android SDK is installed
- Create an Android emulator or connect a physical device
- Run `flutter run` or use Android Studio

#### iOS (macOS only)
- Install Xcode from the App Store
- Run `open ios/Runner.xcworkspace` to open in Xcode
- Build and run from Xcode or use `flutter run`

#### Web
- Run `flutter run -d chrome` to launch in Chrome browser

#### Desktop
- **Windows**: `flutter run -d windows`
- **Linux**: `flutter run -d linux`
- **macOS**: `flutter run -d macos`

## 🎨 Customization

### Fonts
The app uses the Jost font family with the following weights:
- Regular (400)
- Medium (500)
- SemiBold (600)
- Bold (700)

Font files are located in `assets/fonts/`.

### Colors
App colors are defined in `lib/core/constant/app_colors.dart`.

### Theme
The app uses Material Design 3 with custom theming defined in the main app configuration.

## 🧪 Testing

Run the test suite:
```bash
flutter test
```

## 📱 Build for Production

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web
```

## 🔧 Configuration

### Environment Variables
Update API endpoints and configuration in the respective provider files.

### Assets
- Images: Place in `assets/images/`
- Fonts: Place in `assets/fonts/`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support, please contact the development team or open an issue in the repository.

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Flutter Development](https://flutter.dev/development)
- [Material Design 3](https://m3.material.io/)
- [Provider Package](https://pub.dev/packages/provider)
