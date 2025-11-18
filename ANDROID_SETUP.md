# Android Setup for Chatboards App

## Steps to Configure Firebase for Android

### 1. Add Android App in Firebase Console

1. Go to [Firebase Console](https://console.firebase.google.com/project/chatapp-92d0a)
2. Click the **Android icon** (🤖) to add an Android app
3. Fill in the form:
   - **Android package name**: `com.example.hw2`
   - **App nickname**: Chatboards (optional)
   - **Debug signing certificate**: (optional for now)
4. Click "Register app"

### 2. Download google-services.json

1. Download the `google-services.json` file
2. Place it in: `android/app/google-services.json`

### 3. Update Android Build Files

#### File: `android/build.gradle`
Add this line in the `dependencies` section:
```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.4.0'
}
```

#### File: `android/app/build.gradle`
Add this line at the very bottom:
```gradle
apply plugin: 'com.google.gms.google-services'
```

### 4. Update firebase_options.dart

Once you get your Android App ID from Firebase Console, update the Android section in `lib/firebase_options.dart`:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'AIzaSyDWY03lTibQEEEM8IwPa1p3hMOWJDQS1Ec',
  appId: 'YOUR_ANDROID_APP_ID_HERE',  // Get this from Firebase Console
  messagingSenderId: '1052077183406',
  projectId: 'chatapp-92d0a',
  storageBucket: 'chatapp-92d0a.firebasestorage.app',
);
```

### 5. Run the App in Android Studio

1. Open the project in Android Studio
2. Start an Android emulator or connect a physical device
3. Click the **Run** button (▶️)
4. Or use the terminal: `flutter run`

## Quick Checklist

- [ ] Added Android app in Firebase Console
- [ ] Downloaded `google-services.json`
- [ ] Placed `google-services.json` in `android/app/`
- [ ] Updated `android/build.gradle` with Google services classpath
- [ ] Updated `android/app/build.gradle` with apply plugin
- [ ] Got Android App ID from Firebase Console
- [ ] Updated `firebase_options.dart` with Android App ID
- [ ] Enabled Authentication (Email/Password) in Firebase Console
- [ ] Created Firestore Database in Firebase Console
- [ ] Run `flutter pub get`
- [ ] Run the app!

## Troubleshooting

If you get build errors, try:
1. In Android Studio: Build → Clean Project
2. Build → Rebuild Project
3. Or in terminal: `flutter clean && flutter pub get`

---

**After you complete these steps, your Android app will be ready!** 🚀
