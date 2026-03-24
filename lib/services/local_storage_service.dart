import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../utils/constants.dart';

class LocalStorageService {
  static const String _keyUser = 'user_data';
  static const String _keyLevel = 'fitness_level';
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserId = 'user_id';
  static const String _keyWorkoutCompleted = 'workout_completed_';
  static const String _keyDietMode = 'diet_mode';
  static const String _keyDietType = 'diet_type';

  // Save user data locally
  Future<void> saveUser(UserModel user) async {
    try {
      debugPrint('💾 LocalStorageService: Saving user locally');
      final prefs = await SharedPreferences.getInstance();
      final userJson = jsonEncode(user.toJson());
      await prefs.setString(_keyUser, userJson);
      await prefs.setBool(_keyIsLoggedIn, true);
      await prefs.setString(_keyUserId, user.id);
      debugPrint('✅ LocalStorageService: User saved successfully');
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to save user - $e');
      rethrow;
    }
  }

  // Get user data from local storage
  Future<UserModel?> getUser() async {
    try {
      debugPrint('📖 LocalStorageService: Fetching user from local storage');
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_keyUser);
      
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        debugPrint('✅ LocalStorageService: User found');
        return UserModel.fromJson(userMap);
      }
      
      debugPrint('⚠️ LocalStorageService: No user data found');
      return null;
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to get user - $e');
      return null;
    }
  }

  // Save fitness level
  Future<void> saveLevel(FitnessLevel level) async {
    try {
      debugPrint('💾 LocalStorageService: Saving fitness level ${level.name}');
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyLevel, level.name);
      debugPrint('✅ LocalStorageService: Level saved successfully');
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to save level - $e');
      rethrow;
    }
  }

  // Get fitness level
  Future<FitnessLevel?> getLevel() async {
    try {
      debugPrint('📖 LocalStorageService: Fetching fitness level');
      final prefs = await SharedPreferences.getInstance();
      final levelName = prefs.getString(_keyLevel);
      
      if (levelName != null) {
        final level = FitnessLevel.values.firstWhere(
          (e) => e.name == levelName,
          orElse: () => FitnessLevel.beginner,
        );
        debugPrint('✅ LocalStorageService: Level found - ${level.name}');
        return level;
      }
      
      debugPrint('⚠️ LocalStorageService: No level data found');
      return null;
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to get level - $e');
      return null;
    }
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final loggedIn = prefs.getBool(_keyIsLoggedIn) ?? false;
      debugPrint('📖 LocalStorageService: Is logged in - $loggedIn');
      return loggedIn;
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to check login status - $e');
      return false;
    }
  }

  // Get user ID
  Future<String?> getUserId() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString(_keyUserId);
      debugPrint('📖 LocalStorageService: User ID - $userId');
      return userId;
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to get user ID - $e');
      return null;
    }
  }

  // Mark workout as completed for a date
  Future<void> markWorkoutCompleted(DateTime date, bool completed) async {
    try {
      final dateKey = '${date.year}-${date.month}-${date.day}';
      debugPrint('💾 LocalStorageService: Marking workout $dateKey as ${completed ? "completed" : "not completed"}');
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('$_keyWorkoutCompleted$dateKey', completed);
      debugPrint('✅ LocalStorageService: Workout status saved');
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to save workout status - $e');
      rethrow;
    }
  }

  // Check if workout is completed for a date
  Future<bool> isWorkoutCompleted(DateTime date) async {
    try {
      final dateKey = '${date.year}-${date.month}-${date.day}';
      final prefs = await SharedPreferences.getInstance();
      final completed = prefs.getBool('$_keyWorkoutCompleted$dateKey') ?? false;
      debugPrint('📖 LocalStorageService: Workout $dateKey completed - $completed');
      return completed;
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to check workout status - $e');
      return false;
    }
  }

  // Save diet mode (for advanced users)
  Future<void> saveDietMode(DietMode mode) async {
    try {
      debugPrint('💾 LocalStorageService: Saving diet mode ${mode.name}');
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyDietMode, mode.name);
      debugPrint('✅ LocalStorageService: Diet mode saved');
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to save diet mode - $e');
      rethrow;
    }
  }

  // Get diet mode
  Future<DietMode> getDietMode() async {
    try {
      debugPrint('📖 LocalStorageService: Fetching diet mode');
      final prefs = await SharedPreferences.getInstance();
      final modeName = prefs.getString(_keyDietMode);
      
      if (modeName != null) {
        final mode = DietMode.values.firstWhere(
          (e) => e.name == modeName,
          orElse: () => DietMode.maintenance,
        );
        debugPrint('✅ LocalStorageService: Diet mode found - ${mode.name}');
        return mode;
      }
      
      debugPrint('⚠️ LocalStorageService: No diet mode found, using default');
      return DietMode.maintenance;
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to get diet mode - $e');
      return DietMode.maintenance;
    }
  }

  // Save diet type
  Future<void> saveDietType(DietType type) async {
    try {
      debugPrint('💾 LocalStorageService: Saving diet type ${type.name}');
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyDietType, type.name);
      debugPrint('✅ LocalStorageService: Diet type saved');
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to save diet type - $e');
      rethrow;
    }
  }

  // Get diet type
  Future<DietType> getDietType() async {
    try {
      debugPrint('📖 LocalStorageService: Fetching diet type');
      final prefs = await SharedPreferences.getInstance();
      final typeName = prefs.getString(_keyDietType);
      
      if (typeName != null) {
        final type = DietType.values.firstWhere(
          (e) => e.name == typeName,
          orElse: () => DietType.nonVegetarian,
        );
        debugPrint('✅ LocalStorageService: Diet type found - ${type.name}');
        return type;
      }
      
      debugPrint('⚠️ LocalStorageService: No diet type found, using default');
      return DietType.nonVegetarian;
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to get diet type - $e');
      return DietType.nonVegetarian;
    }
  }

  // Clear all data (on logout)
  Future<void> clearAll() async {
    try {
      debugPrint('🗑️ LocalStorageService: Clearing all local data');
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      debugPrint('✅ LocalStorageService: All data cleared');
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to clear data - $e');
      rethrow;
    }
  }

  // Update user field
  Future<void> updateUserField(String field, dynamic value) async {
    try {
      debugPrint('💾 LocalStorageService: Updating user field $field');
      final user = await getUser();
      if (user != null) {
        final userMap = user.toJson();
        userMap[field] = value;
        userMap['updatedAt'] = DateTime.now().toIso8601String();
        final updatedUser = UserModel.fromJson(userMap);
        await saveUser(updatedUser);
        debugPrint('✅ LocalStorageService: User field updated');
      }
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to update user field - $e');
      rethrow;
    }
  }

  // Save daily progress
  Future<void> saveDailyProgress(Map<String, dynamic> progressJson) async {
    try {
      // final date = progressJson['date']; // Expecting ISO string or similar unique ID
      // Ideally use the ID from the model which is date-based
      final id = progressJson['id'];
      debugPrint('💾 LocalStorageService: Saving daily progress for $id');
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('daily_progress_$id', jsonEncode(progressJson));
      debugPrint('✅ LocalStorageService: Daily progress saved');
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to save daily progress - $e');
      rethrow;
    }
  }

  // Get daily progress
  Future<Map<String, dynamic>?> getDailyProgress(String dateId) async {
    try {
      debugPrint('📖 LocalStorageService: Fetching daily progress for $dateId');
      final prefs = await SharedPreferences.getInstance();
      final progressString = prefs.getString('daily_progress_$dateId');
      
      if (progressString != null) {
        debugPrint('✅ LocalStorageService: Daily progress found');
        return jsonDecode(progressString) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      debugPrint('❌ LocalStorageService: Failed to get daily progress - $e');
      return null;
    }
  }
}
