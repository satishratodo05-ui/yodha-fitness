import 'package:flutter/material.dart';
import '../models/workout_model.dart';
import '../services/local_storage_service.dart';
import '../utils/constants.dart';
import '../utils/mock_data.dart';

class WorkoutProvider with ChangeNotifier {
  final LocalStorageService _localStorage = LocalStorageService();

  List<WorkoutModel> _workouts = [];
  bool _isLoading = false;
  String? _error;
  // FitnessLevel? _currentLevel;
  final Map<String, bool> _completionStatus = {};

  List<WorkoutModel> get workouts => _workouts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Initialize workouts based on user level
  Future<void> initializeWorkouts(FitnessLevel level) async {
    try {
      debugPrint('💪 WorkoutProvider: Initializing workouts for ${level.name}');
      _isLoading = true;
      // _currentLevel = level;
      notifyListeners();

      // Load workouts from mock data
      _workouts = MockData.getWorkoutsByLevel(level);

      // Load completion status
      await _loadCompletionStatus();

      _isLoading = false;
      debugPrint('✅ WorkoutProvider: Loaded ${_workouts.length} workouts');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ WorkoutProvider: Initialization error - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load completion status from local storage
  Future<void> _loadCompletionStatus() async {
    try {
      final today = DateTime.now();
      final isCompleted = await _localStorage.isWorkoutCompleted(today);
      _completionStatus[_getDateKey(today)] = isCompleted;
    } catch (e) {
      debugPrint('❌ WorkoutProvider: Failed to load completion status - $e');
    }
  }

  // Get today's workout
  WorkoutModel? getTodaysWorkout() {
    if (_workouts.isEmpty) return null;

    final today = DateTime.now();
    final dayOfWeek = today.weekday; // 1 = Monday, 7 = Sunday

    // Find workout for today
    final todaysWorkout = _workouts.firstWhere(
      (workout) => workout.dayOfWeek == dayOfWeek,
      orElse: () => _workouts.first,
    );

    debugPrint('💪 WorkoutProvider: Today\'s workout - ${todaysWorkout.name}');
    return todaysWorkout;
  }

  // Get workout by ID
  WorkoutModel? getWorkoutById(String id) {
    try {
      return _workouts.firstWhere((workout) => workout.id == id);
    } catch (e) {
      debugPrint('⚠️ WorkoutProvider: Workout not found - $id');
      return null;
    }
  }

  // Mark workout as complete
  Future<void> markWorkoutComplete(DateTime date, bool completed) async {
    try {
      debugPrint('💪 WorkoutProvider: Marking workout as ${completed ? "complete" : "incomplete"}');
      
      await _localStorage.markWorkoutCompleted(date, completed);
      _completionStatus[_getDateKey(date)] = completed;
      
      debugPrint('✅ WorkoutProvider: Workout status updated');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ WorkoutProvider: Failed to update workout status - $e');
      _error = e.toString();
      notifyListeners();
    }
  }

  // Check if workout is completed for a date
  bool isWorkoutCompleted(DateTime date) {
    final key = _getDateKey(date);
    return _completionStatus[key] ?? false;
  }

  // Check if today's workout is completed
  bool get isTodaysWorkoutCompleted {
    return isWorkoutCompleted(DateTime.now());
  }

  // Toggle today's workout completion
  Future<void> toggleTodaysWorkout() async {
    final today = DateTime.now();
    final currentStatus = isWorkoutCompleted(today);
    await markWorkoutComplete(today, !currentStatus);
  }

  // Get workouts by muscle group
  List<WorkoutModel> getWorkoutsByMuscleGroup(MuscleGroup muscleGroup) {
    return _workouts.where((workout) => workout.muscleGroup == muscleGroup).toList();
  }

  // Get weekly completion rate
  Future<double> getWeeklyCompletionRate() async {
    try {
      int completedDays = 0;
      final today = DateTime.now();

      for (int i = 0; i < 7; i++) {
        final date = today.subtract(Duration(days: i));
        if (await _localStorage.isWorkoutCompleted(date)) {
          completedDays++;
        }
      }

      final rate = completedDays / 7.0;
      debugPrint('💪 WorkoutProvider: Weekly completion rate - ${(rate * 100).toStringAsFixed(1)}%');
      return rate;
    } catch (e) {
      debugPrint('❌ WorkoutProvider: Failed to calculate completion rate - $e');
      return 0.0;
    }
  }

  // Get total workout time for the week
  int getTotalWeeklyDuration() {
    return _workouts.fold(0, (sum, workout) => sum + workout.duration);
  }

  // Get total exercises count
  int getTotalExercises() {
    return _workouts.fold(0, (sum, workout) => sum + workout.totalExercises);
  }

  // Refresh workouts (when level changes)
  Future<void> refreshWorkouts(FitnessLevel level) async {
    await initializeWorkouts(level);
  }

  // Helper to get date key
  String _getDateKey(DateTime date) {
    return '${date.year}-${date.month}-${date.day}';
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
