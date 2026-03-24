# Changelog - Firebase Authentication Integration
**Date:** 2026-02-12

## Added
- **Firebase Core & Auth Dependencies**: Added `firebase_core` and `firebase_auth` to `pubspec.yaml`.
- **Google Services Configuration**: added `google-services.json` to `android/app/` and updated `build.gradle` and `settings.gradle` to apply the plugin.

## Modified
- **`lib/main.dart`**:
    - Initialized `Firebase.initializeApp()` in `main()`.
    - Added platform-specific Firebase initialization for Web/Windows (fallback mock config).
- **`lib/services/auth_service.dart`**:
    - Replaced mock implementation with `FirebaseAuth` logic.
    - Implemented `signInWithEmailAndPassword` and `signUpWithEmailAndPassword`.
- **`lib/providers/auth_provider.dart`**:
    - Updated methods to call `AuthService` and handle Firebase exceptions.
    - Added error handling and state management for Auth.
- **`lib/modules/authentication/login_screen.dart`**:
    - Completely rewrote UI to support Email/Password input.
    - Added Toggle between **Log In** and **Sign Up** modes.
    - Integrated with `AuthProvider` for real authentication.

## Notes
- To run on Android, ensure a device/emulator is connected.
- To run on Web/Windows, ensure the `FirebaseOptions` in `lib/main.dart` are updated with your specific project keys from the Firebase Console.
