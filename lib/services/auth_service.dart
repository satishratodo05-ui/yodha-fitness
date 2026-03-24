import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;
  
  // Get current user ID
  String? get currentUserId => _auth.currentUser?.uid;

  // Check if user is logged in
  bool get isLoggedIn => _auth.currentUser != null;

  // Stream of auth changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign In with Email and Password
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      debugPrint('🔐 AuthService: Attempting login with email: $email');
      final credential = await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password,
      );
      debugPrint('✅ AuthService: Login successful, UID: ${credential.user?.uid}');
      return credential;
    } catch (e) {
      debugPrint('❌ AuthService: Login failed - $e');
      rethrow;
    }
  }

  // Sign Up with Email and Password
  Future<UserCredential> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      debugPrint('🔐 AuthService: Attempting signup with email: $email');
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password,
      );
      debugPrint('✅ AuthService: Signup successful, UID: ${credential.user?.uid}');
      return credential;
    } catch (e) {
      debugPrint('❌ AuthService: Signup failed - $e');
      rethrow;
    }
  }

  // Sign Out
  Future<void> signOut() async {
    try {
      debugPrint('🔐 AuthService: Signing out user');
      await _auth.signOut();
      debugPrint('✅ AuthService: Sign out successful');
    } catch (e) {
      debugPrint('❌ AuthService: Sign out failed - $e');
      rethrow;
    }
  }

  // Send Password Reset Email
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      debugPrint('🔐 AuthService: Sending password reset email to $email');
      await _auth.sendPasswordResetEmail(email: email);
      debugPrint('✅ AuthService: Password reset email sent');
    } catch (e) {
      debugPrint('❌ AuthService: Failed to send password reset email - $e');
      rethrow;
    }
  }

  // Delete account
  Future<void> deleteAccount() async {
    try {
      debugPrint('🔐 AuthService: Deleting user account');
      await _auth.currentUser?.delete();
      debugPrint('✅ AuthService: Account deleted successfully');
    } catch (e) {
      debugPrint('❌ AuthService: Account deletion failed - $e');
      rethrow;
    }
  }
}
