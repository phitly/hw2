# Chatboards - Message Board App

A modern Flutter-based message board application with Firebase integration.

## Features

✅ **Splash Screen** - Beautiful animated splash screen with gradient background  
✅ **User Authentication** - Email/password registration and login with Firebase Auth  
✅ **Cloud Firestore Integration** - User profiles stored with first name, last name, role, and registration date  
✅ **Message Boards** - Multiple themed boards (General, Technology, Sports, Entertainment, Gaming, Food)  
✅ **Real-time Chat** - Live messaging with timestamps and user identification  
✅ **Navigation Drawer** - Easy access to Message Boards, Profile, and Settings  
✅ **Profile Management** - Edit user information (first name, last name, role)  
✅ **Settings** - Change email, password, date of birth, and logout functionality

## Screenshots

The app includes:
- Animated splash screen with "Chatboards for the New Age" branding
- Login/Registration screens with form validation
- Message boards home with icon-based navigation
- Real-time chat interface with message bubbles
- Profile editing capabilities
- Comprehensive settings panel

## Firebase Setup Instructions

### Step 1: Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### Step 2: Configure Firebase

1. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)

2. Run the FlutterFire configuration command:
```bash
flutterfire configure
```

This will:
- Create a new Firebase project or select an existing one
- Register your Flutter app with Firebase
- Generate `firebase_options.dart` with your project credentials

### Step 3: Enable Firebase Services

In the Firebase Console:

1. **Enable Authentication**
   - Go to Authentication → Sign-in method
   - Enable "Email/Password" provider

2. **Enable Cloud Firestore**
   - Go to Firestore Database → Create database
   - Start in **test mode** (or production mode with proper security rules)
   - Choose a location

3. **Set up Firestore Security Rules** (recommended for production):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own user document
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // All authenticated users can read message boards
    match /messageBoards/{board}/messages/{message} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
  }
}
```

## Installation & Running

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Firebase account

### Install Dependencies

```bash
flutter pub get
```

### Run the App

```bash
# For iOS Simulator
flutter run

# For Android Emulator
flutter run

# For Web
flutter run -d chrome

# For specific device
flutter devices  # List available devices
flutter run -d <device-id>
```

## Project Structure

```
lib/
├── main.dart                          # App entry point with routing
├── firebase_options.dart              # Firebase configuration
└── screens/
    ├── splash_screen.dart             # Animated splash screen
    ├── login_screen.dart              # User login
    ├── register_screen.dart           # User registration
    ├── message_boards_screen.dart     # Home screen with board list
    ├── chat_screen.dart               # Real-time chat interface
    ├── profile_screen.dart            # Profile editing
    └── settings_screen.dart           # Settings and logout
```

## Dependencies

- `firebase_core`: ^3.6.0 - Firebase initialization
- `firebase_auth`: ^5.3.1 - User authentication
- `cloud_firestore`: ^5.4.4 - NoSQL database
- `intl`: ^0.19.0 - Date formatting

## Database Schema

### Users Collection (`users/{userId}`)
```json
{
  "uid": "string",
  "email": "string",
  "firstName": "string",
  "lastName": "string",
  "displayName": "string",
  "role": "string",
  "registrationDateTime": "timestamp",
  "dob": "timestamp (optional)"
}
```

### Messages Collection (`messageBoards/{boardName}/messages/{messageId}`)
```json
{
  "message": "string",
  "userId": "string",
  "username": "string",
  "timestamp": "timestamp"
}
```

## Usage

1. **First Launch**: The app shows a splash screen and checks authentication status
2. **Register/Login**: Create an account or login with existing credentials
3. **Browse Boards**: View available message boards on the home screen
4. **Join Conversations**: Tap any board to enter the chat room
5. **Send Messages**: Type and send messages in real-time
6. **Manage Profile**: Access profile settings from the drawer menu
7. **Settings**: Change password, email, or personal information

## Features in Detail

### Authentication
- Email/password authentication via Firebase Auth
- Form validation for all input fields
- Secure password handling
- Error handling with user-friendly messages

### Real-time Messaging
- Messages appear instantly using Firestore snapshots
- Timestamp formatting (Today, Yesterday, or date)
- User identification with display names
- Message bubbles with different colors for current user

### Profile Management
- Edit first name, last name, and role
- Profile information synced with Firestore
- Display name automatically generated from name fields

### Settings
- Change email address (with verification)
- Change password (with re-authentication)
- Set date of birth
- Secure logout functionality

## Troubleshooting

### Firebase Not Initialized
If you see "Firebase not initialized" errors:
1. Make sure you ran `flutterfire configure`
2. Check that `firebase_options.dart` exists
3. Verify Firebase is initialized before `runApp()`

### Build Errors
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### iOS Specific
If running on iOS, ensure you have:
```bash
cd ios
pod install
cd ..
```

## Development Notes

- The app uses Material Design 3
- Deep purple is the primary theme color
- All screens are responsive and work on different screen sizes
- Navigation is handled with named routes
- Real-time updates use Firestore streams

## License

This project is created for educational purposes.

## Author

Created as part of a mobile development assignment.
