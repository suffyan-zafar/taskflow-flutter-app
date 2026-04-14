# TaskFlow Mobile - Flutter Task Management App

A beautiful and efficient task management mobile application built with Flutter, integrating with the ASP.NET Core backend API.

## Features

- ✅ **JWT Authentication**: Secure login and registration with automatic token refresh
- ✅ **Task Management**: Full CRUD operations for tasks
- ✅ **Task Filtering**: Filter by status (Pending, In Progress, Completed) and priority
- ✅ **Dark/Light Mode**: Seamless theme switching
- ✅ **Profile Management**: Update user profile information
- ✅ **Beautiful UI**: Modern Material 3 design with gradients
- ✅ **Offline Storage**: Secure token storage and data persistence
- ✅ **Real-time Stats**: Dashboard with task statistics

## Tech Stack

- **Flutter** - Cross-platform mobile framework
- **Provider** - State management
- **Dio** - HTTP client with interceptors
- **Shared Preferences** - Local data storage
- **Flutter Secure Storage** - Secure token storage
- **Google Fonts** - Inter font family
- **Iconsax** - Beautiful icon set
- **Material 3** - Latest Material Design

## Project Structure

```
lib/
├── config/
│   ├── constants.dart          # API endpoints and storage keys
│   └── theme.dart               # Light and dark themes
├── models/
│   ├── user_model.dart          # User data model
│   └── task_model.dart          # Task data model with enums
├── providers/
│   ├── auth_provider.dart       # Authentication state management
│   ├── task_provider.dart       # Task operations and filtering
│   └── theme_provider.dart      # Theme switching
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart    # Login page
│   │   └── register_screen.dart # Registration page
│   └── tasks/
│       ├── dashboard_screen.dart # Main dashboard with stats
│       ├── task_form_screen.dart # Create/Edit task form
│       └── profile_screen.dart   # User profile page
├── services/
│   └── api_service.dart         # API integration with JWT handling
├── utils/
│   ├── validators.dart          # Form validation functions
│   └── date_formatter.dart      # Date formatting utilities
├── widgets/
│   ├── custom_button.dart       # Reusable button component
│   ├── custom_input.dart        # Reusable input component
│   └── task_card.dart           # Task card component
└── main.dart                    # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK (>= 3.0.0)
- Dart SDK (>= 3.0.0)
- Android Studio / Xcode
- ASP.NET Core backend running

### Installation

1. **Navigate to the project directory**
   ```bash
   cd "/Users/dev/Desktop/Task Managment/task_mobile"
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API URL**

   Open `lib/config/constants.dart` and update the `baseUrl`:

   ```dart
   // For Android Emulator
   static const String baseUrl = 'http://10.0.2.2:7001/api';

   // For iOS Simulator
   static const String baseUrl = 'http://localhost:7001/api';

   // For Physical Device (replace with your computer's IP)
   static const String baseUrl = 'http://192.168.1.xxx:7001/api';

   // For Production
   static const String baseUrl = 'https://your-api-url.com/api';
   ```

4. **Run the app**
   ```bash
   # Check available devices
   flutter devices

   # Run on specific device
   flutter run -d <device-id>

   # Run in debug mode
   flutter run

   # Run in release mode
   flutter run --release
   ```

## API Integration

The app integrates with the ASP.NET Core backend using the following endpoints:

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/refresh-token` - Refresh access token
- `GET /api/auth/profile` - Get user profile
- `PUT /api/auth/profile` - Update user profile
- `POST /api/auth/revoke-token` - Logout

### Tasks
- `GET /api/tasks` - Get all tasks (with filters)
- `GET /api/tasks/{id}` - Get task by ID
- `POST /api/tasks` - Create new task
- `PUT /api/tasks/{id}` - Update task
- `DELETE /api/tasks/{id}` - Delete task

## Features Implementation

### Authentication Flow
- JWT token-based authentication
- Automatic token refresh using Dio interceptors
- Secure storage with FlutterSecureStorage
- Persistent login sessions

### State Management (Provider)
- **AuthProvider**: Manages user authentication state
- **TaskProvider**: Handles task CRUD operations and filtering
- **ThemeProvider**: Controls app theme

### Security
- Password validation (min 6 chars, uppercase, number)
- Email format validation
- Secure token storage
- Automatic token refresh
- HTTPS communication

### UI/UX
- Material 3 design system
- Gradient color schemes
- Dark/Light mode with smooth transitions
- Pull-to-refresh
- Loading states
- Empty states
- Toast notifications
- Form validation feedback

## Building for Production

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle (Google Play)
```bash
flutter build appbundle --release
```

### iOS (requires macOS)
```bash
flutter build ios --release
```

## Configuration

### Android Permissions
The app requires internet permission (configured in `android/app/src/main/AndroidManifest.xml`).

### iOS Permissions
Network permissions are configured in `ios/Runner/Info.plist`.

## Troubleshooting

### Common Issues

1. **Cannot connect to API**
   - Ensure backend is running
   - Check API URL in `lib/config/constants.dart`
   - For Android emulator, use `10.0.2.2` instead of `localhost`
   - For physical device, use your computer's IP address

2. **Build errors**
   ```bash
   flutter clean
   flutter pub get
   ```

3. **Token expired errors**
   - The app automatically refreshes tokens
   - If refresh fails, user will be logged out

4. **Dark mode not working**
   - Check ThemeProvider initialization
   - Clear app data and restart

## Development

### Code Style
- Follow Flutter style guide
- Use meaningful variable names
- Keep widgets small and focused
- Prefer const constructors

### Adding New Features
1. Create necessary models in `lib/models/`
2. Add API methods in `lib/services/api_service.dart`
3. Update providers if needed
4. Create UI screens in `lib/screens/`
5. Add reusable widgets in `lib/widgets/`

### Testing
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart
```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_fonts: ^6.1.0
  flutter_svg: ^2.0.9
  provider: ^6.1.1
  http: ^1.1.2
  dio: ^5.4.0
  shared_preferences: ^2.2.2
  flutter_secure_storage: ^9.0.0
  intl: ^0.18.1
  fluttertoast: ^8.2.4
  iconsax: ^0.0.8
```

## License

This project is open source and available under the MIT License.

## Support

For issues or questions:
- Check the troubleshooting section
- Review the API documentation
- Check Flutter documentation: https://docs.flutter.dev

---

**Built with ❤️ using Flutter**
