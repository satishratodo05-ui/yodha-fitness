import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/local_storage_service.dart';
import '../utils/constants.dart';

class UserProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  final LocalStorageService _localStorage = LocalStorageService();

  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  FitnessLevel? get currentLevel => _user?.level;

  // Set mock user for testing/demo
  Future<void> setMockUser({
    required String name,
    required String mobile,
    double? weight,
    int? age,
    double? height,
    FitnessLevel? level,
  }) async {
    debugPrint('👤 UserProvider: Setting mock user');
    _user = UserModel(
      id: 'mock_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      mobile: mobile,
      weight: weight ?? 70.0,
      age: age ?? 25,
      height: height ?? 175.0,
      level: level ?? FitnessLevel.beginner,
      createdAt: DateTime.now(),
    );
    await _localStorage.saveUser(_user!);
    await _localStorage.saveLevel(_user!.level);
    notifyListeners();
  }

  // Initialize user data
  Future<void> initializeUser() async {
    try {
      debugPrint('👤 UserProvider: Initializing user data');
      _isLoading = true;
      notifyListeners();

      // Try to load from local storage first
      _user = await _localStorage.getUser();

      // If not found locally and user is logged in, fetch from Firestore
      if (_user == null && _authService.isLoggedIn) {
        final userId = _authService.currentUserId;
        if (userId != null) {
          _user = await _firestoreService.getUser(userId);
          if (_user != null) {
            await _localStorage.saveUser(_user!);
          }
        }
      }

      _isLoading = false;
      debugPrint('✅ UserProvider: User initialized - ${_user?.name}');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ UserProvider: Initialization error - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Create user profile
  Future<bool> createProfile({
    required String name,
    required String mobile,
    required double weight,
    required int age,
    required double height,
    required FitnessLevel level,
  }) async {
    try {
      debugPrint('👤 UserProvider: Creating user profile');
      _isLoading = true;
      _error = null;
      notifyListeners();

      final userId = _authService.currentUserId ?? DateTime.now().millisecondsSinceEpoch.toString();

      _user = UserModel(
        id: userId,
        name: name,
        mobile: mobile,
        weight: weight,
        age: age,
        height: height,
        level: level,
        createdAt: DateTime.now(),
      );

      // Save to Firestore
      await _firestoreService.saveUser(_user!);

      // Save to local storage
      await _localStorage.saveUser(_user!);
      await _localStorage.saveLevel(level);

      _isLoading = false;
      debugPrint('✅ UserProvider: Profile created successfully');
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('❌ UserProvider: Profile creation error - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update user profile
  Future<bool> updateProfile({
    String? name,
    double? weight,
    int? age,
    double? height,
    FitnessLevel? level,
  }) async {
    if (_user == null) return false;

    try {
      debugPrint('👤 UserProvider: Updating user profile');
      _isLoading = true;
      _error = null;
      notifyListeners();

      _user = _user!.copyWith(
        name: name,
        weight: weight,
        age: age,
        height: height,
        level: level,
        updatedAt: DateTime.now(),
      );

      // Update in Firestore
      await _firestoreService.saveUser(_user!);

      // Update in local storage
      await _localStorage.saveUser(_user!);
      if (level != null) {
        await _localStorage.saveLevel(level);
      }

      _isLoading = false;
      debugPrint('✅ UserProvider: Profile updated successfully');
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('❌ UserProvider: Profile update error - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update fitness level
  Future<bool> updateLevel(FitnessLevel level) async {
    return await updateProfile(level: level);
  }

  // Update weight
  Future<bool> updateWeight(double weight) async {
    return await updateProfile(weight: weight);
  }

  // Get user BMI
  double? get bmi => _user?.bmi;

  // Get user BMI category
  String? get bmiCategory => _user?.bmiCategory;

  // Clear user data
  void clearUser() {
    debugPrint('👤 UserProvider: Clearing user data');
    _user = null;
    _error = null;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
