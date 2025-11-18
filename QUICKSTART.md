# ⚡ Quick Start Guide - Get Running in 5 Minutes!

## Prerequisites
- Flutter installed (run `flutter doctor` to verify)
- Firebase account (free)
- Code editor (VS Code recommended)

## 🚀 Fast Setup (5 Steps)

### Step 1: Install FlutterFire CLI (1 min)
```bash
dart pub global activate flutterfire_cli
```

### Step 2: Get Dependencies (30 sec)
```bash
cd /Users/bnobnji/hw2
flutter pub get
```

### Step 3: Configure Firebase (2 min)
```bash
flutterfire configure
```
- Select or create a Firebase project
- Choose platforms: iOS, Android, Web, macOS
- This generates `lib/firebase_options.dart` with your credentials

### Step 4: Enable Firebase Services (1 min)
Go to [Firebase Console](https://console.firebase.google.com/):

1. **Enable Authentication**:
   - Click "Authentication" → "Get Started"
   - Sign-in method tab → Enable "Email/Password"

2. **Create Firestore Database**:
   - Click "Firestore Database" → "Create database"
   - Select "Start in test mode"
   - Choose a location

### Step 5: Run! (30 sec)
```bash
flutter run
```

## ✅ That's It!

Your app is now running with:
- ✅ Beautiful splash screen
- ✅ User registration & login
- ✅ 6 message boards
- ✅ Real-time chat
- ✅ Profile management
- ✅ Settings & logout

## 🧪 Test the App

1. **Register** a new account
2. **Login** with your credentials
3. **Browse** the message boards
4. **Open** any board and **send a message**
5. **Open profile** from the drawer menu
6. **Edit** your information

## 📱 Platform-Specific Commands

```bash
# iOS
flutter run -d ios

# Android
flutter run -d android

# Web
flutter run -d chrome

# macOS
flutter run -d macos
```

## 🔧 Troubleshooting

### If build fails:
```bash
flutter clean
flutter pub get
flutter run
```

### If iOS pods fail:
```bash
cd ios
pod install
cd ..
flutter run
```

### If Firebase not working:
- Verify `flutterfire configure` completed successfully
- Check Firebase Console has Auth and Firestore enabled
- Ensure you have internet connection

## 📚 Need More Info?

- **Full Documentation**: See `README.md`
- **Firebase Setup Guide**: See `FIREBASE_SETUP.md`
- **Implementation Details**: See `IMPLEMENTATION_SUMMARY.md`
- **App Flow**: See `APP_FLOW_GUIDE.md`

## 🎉 Features Summary

| Feature | Status | Location |
|---------|--------|----------|
| Splash Screen | ✅ | `splash_screen.dart` |
| Login | ✅ | `login_screen.dart` |
| Register | ✅ | `register_screen.dart` |
| Message Boards | ✅ | `message_boards_screen.dart` |
| Chat | ✅ | `chat_screen.dart` |
| Profile | ✅ | `profile_screen.dart` |
| Settings | ✅ | `settings_screen.dart` |
| Firebase Auth | ✅ | All screens |
| Firestore | ✅ | Real-time data |
| Navigation | ✅ | Drawer menu |

---

**Ready to Code!** 🚀

Your complete message board app is ready. Just run `flutterfire configure` and `flutter run`!
