import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../services/local_storage_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final LocalStorageService _localStorage = LocalStorageService();

  bool _isLoading = false;
  String? _error;
  
  // Temporary storage for registration flow
  String? _tempName;
  String? _tempEmail;

  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _authService.isLoggedIn;
  String? get currentUserId => _authService.currentUserId;
  User? get currentUser => _authService.currentUser;
  
  // compatibility getters
  String? get userName => _tempName ?? currentUser?.displayName;
  // Map email to phoneNumber for existing UI compatibility until refactor
  String? get phoneNumber => _tempEmail ?? currentUser?.email; 

  // Sign In with Email
  Future<bool> signIn(String email, String password) async {
    try {
      debugPrint('🔐 AuthProvider: Starting login process');
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      _tempEmail = email;

      debugPrint('✅ AuthProvider: Login successful');
      _isLoading = false;
      notifyListeners();
      return true;

    } catch (e) {
      debugPrint('❌ AuthProvider: Login error - $e');
      _error = _mapFirebaseError(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Sign Up with Email
  Future<bool> signUp({
    required String email, 
    required String password,
    required String name,
  }) async {
    try {
      debugPrint('🔐 AuthProvider: Starting signup process');
      _isLoading = true;
      _error = null;
      notifyListeners();

      final credential = await _authService.signUpWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Update display name
      await credential.user?.updateDisplayName(name);
      
      _tempEmail = email;
      _tempName = name;

      debugPrint('✅ AuthProvider: Signup successful');
      _isLoading = false;
      notifyListeners();
      return true;

    } catch (e) {
      debugPrint('❌ AuthProvider: Signup error - $e');
      _error = _mapFirebaseError(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      debugPrint('🔐 AuthProvider: Logging out');
      _isLoading = true;
      notifyListeners();

      await _authService.signOut();
      await _localStorage.clearAll();

      _isLoading = false;
      _error = null;
      _tempName = null;
      _tempEmail = null;
      
      debugPrint('✅ AuthProvider: Logout successful');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ AuthProvider: Logout error - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Reset Password
  Future<bool> resetPassword(String email) async {
    try {
      debugPrint('🔐 AuthProvider: Starting password reset for $email');
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _authService.sendPasswordResetEmail(email: email);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('❌ AuthProvider: Password reset error - $e');
      _error = _mapFirebaseError(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  String _mapFirebaseError(dynamic e) {
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'user-not-found':
          return 'No user found with this email.';
        case 'wrong-password':
          return 'Wrong password provided.';
        case 'email-already-in-use':
          return 'The account already exists for that email.';
        case 'invalid-email':
          return 'The email address is not valid.';
        case 'weak-password':
          return 'The password provided is too weak.';
        default:
          return e.message ?? 'An error occurred. Please try again.';
      }
    }
    return e.toString();
  }
}
