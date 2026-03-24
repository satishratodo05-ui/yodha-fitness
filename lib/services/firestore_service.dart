import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../models/workout_model.dart';
import '../models/progress_model.dart';
import '../models/nutrition_model.dart';
import '../utils/constants.dart';

// Mock Firestore service - all operations are no-ops
// Data is stored in local storage via LocalStorageService
class FirestoreService {
  // All methods are stubs that do nothing
  // The app uses LocalStorageService for data persistence
  
  Future<void> saveUser(UserModel user) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
  }

  Future<UserModel?> getUser(String userId) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
    return null;
  }

  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
  }

  Future<void> saveWorkout(WorkoutModel workout) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
  }

  Future<List<WorkoutModel>> getWorkoutsByLevel(FitnessLevel level) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
    return [];
  }

  Future<void> saveProgress(ProgressModel progress) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
  }

  Future<ProgressModel?> getProgressByDate(String userId, DateTime date) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
    return null;
  }

  Future<List<ProgressModel>> getProgressHistory(String userId, {int days = 30}) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
    return [];
  }

  Future<void> updateProgress(String userId, String progressId, Map<String, dynamic> data) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
  }

  Future<void> saveMeal(MealModel meal) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
  }

  Future<List<MealModel>> getMeals() async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
    return [];
  }

  Future<void> deleteUserData(String userId) async {
    debugPrint('ℹ️ FirestoreService: Using local storage instead of Firestore');
  }
}
