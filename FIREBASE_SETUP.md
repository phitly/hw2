# Firebase Setup Guide for Chatboards App

## Quick Setup Steps

### 1. Install FlutterFire CLI

First, install the FlutterFire CLI globally:

```bash
dart pub global activate flutterfire_cli
```

If you get a PATH warning, add this to your shell profile (~/.zshrc or ~/.bashrc):

```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

Then reload your shell:
```bash
source ~/.zshrc
```

### 2. Login to Firebase

```bash
firebase login
```

If you don't have Firebase CLI installed:
```bash
npm install -g firebase-tools
```

### 3. Configure Firebase for Your Flutter Project

From your project root directory, run:

```bash
flutterfire configure
```

This interactive command will:
1. Ask you to select or create a Firebase project
2. Ask which platforms you want to configure (select iOS, Android, Web, macOS)
3. Automatically generate `lib/firebase_options.dart` with your credentials
4. Update platform-specific files

**Note**: This will replace the template `firebase_options.dart` file with your actual Firebase configuration.

### 4. Enable Firebase Services

Go to [Firebase Console](https://console.firebase.google.com/) and select your project:

#### Enable Authentication:
1. Click "Authentication" in the left menu
2. Click "Get Started" if it's your first time
3. Go to "Sign-in method" tab
4. Click on "Email/Password"
5. Enable the first toggle (Email/Password)
6. Click "Save"

#### Enable Cloud Firestore:
1. Click "Firestore Database" in the left menu
2. Click "Create database"
3. Select "Start in test mode" for development (or production mode for deployment)
4. Choose a location (select the closest to your users)
5. Click "Enable"

#### Set Up Firestore Security Rules:

In Firestore Database → Rules tab, paste:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Message boards
    match /messageBoards/{board}/messages/{message} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && 
        request.resource.data.userId == request.auth.uid;
      allow update, delete: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
  }
}
```

Click "Publish" to apply the rules.

### 5. Install Dependencies

```bash
flutter pub get
```

### 6. Platform-Specific Setup

#### For iOS:
```bash
cd ios
pod install
cd ..
```

#### For Android:
No additional steps needed - FlutterFire CLI handles it!

#### For Web:
No additional steps needed - FlutterFire CLI handles it!

### 7. Run the App

```bash
flutter run
```

Or for a specific platform:
```bash
flutter run -d chrome        # Web
flutter run -d macos         # macOS
flutter run -d android       # Android
flutter run -d ios           # iOS
```

## Verification Checklist

✅ FlutterFire CLI installed  
✅ Firebase project created  
✅ `flutterfire configure` completed successfully  
✅ `lib/firebase_options.dart` generated with real credentials  
✅ Firebase Authentication enabled (Email/Password)  
✅ Cloud Firestore database created  
✅ Firestore security rules configured  
✅ Dependencies installed (`flutter pub get`)  
✅ App runs without Firebase errors  

## Common Issues & Solutions

### Issue: "No Firebase App has been created"
**Solution**: Make sure you ran `flutterfire configure` and the app includes the generated `firebase_options.dart`

### Issue: FlutterFire command not found
**Solution**: Add Flutter's pub cache to your PATH:
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

### Issue: Firebase authentication not working
**Solution**: 
1. Check that Email/Password is enabled in Firebase Console
2. Verify your app is using the correct Firebase project
3. Check internet connection

### Issue: Firestore permission denied
**Solution**: 
1. Make sure you're logged in (authenticated)
2. Check Firestore security rules allow the operation
3. For development, you can temporarily use test mode

### Issue: iOS build fails
**Solution**:
```bash
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter run
```

### Issue: Android build fails
**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

## Testing Your Setup

1. Run the app
2. Register a new account
3. Login with your credentials
4. Navigate to a message board
5. Send a test message
6. Check Firebase Console → Firestore Database to see your data

## Firebase Console URLs

- **Project Overview**: https://console.firebase.google.com/project/YOUR_PROJECT_ID/overview
- **Authentication**: https://console.firebase.google.com/project/YOUR_PROJECT_ID/authentication
- **Firestore**: https://console.firebase.google.com/project/YOUR_PROJECT_ID/firestore

Replace `YOUR_PROJECT_ID` with your actual Firebase project ID.

## Security Best Practices

For production deployment:

1. **Enable App Check** to protect against abuse
2. **Use stricter Firestore rules** (see README.md)
3. **Enable email verification** for new accounts
4. **Set up Firebase Analytics** for monitoring
5. **Configure rate limiting** to prevent spam
6. **Use environment variables** for sensitive data
7. **Enable multi-factor authentication** (optional)

## Need Help?

- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)

---

**Ready to go!** Once you complete these steps, your Chatboards app will be fully functional with Firebase backend! 🚀
