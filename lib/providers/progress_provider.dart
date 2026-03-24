import 'dart:async';
import 'package:flutter/material.dart';
import '../models/progress_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/local_storage_service.dart';
import '../services/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  final LocalStorageService _localStorage = LocalStorageService();

  final List<ProgressModel> _progressHistory = [];
  ProgressModel? _todaysProgress;
  bool _isLoading = false;
  String? _error;

  // Step Tracking State
  bool _isTracking = false;
  Timer? _trackingTimer;
  DateTime? _sessionStartTime;
  int _sessionDurationSeconds = 0;
  
  // Public Accessors
  List<ProgressModel> get progressHistory => _progressHistory;
  ProgressModel? get todaysProgress => _todaysProgress;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isTracking => _isTracking;
  int get sessionDurationSeconds => _sessionDurationSeconds;

  // Water Goal
  int _waterGoal = 2000;
  int get waterGoal => _waterGoal;
  double get waterProgressPercentage {
    if (_todaysProgress == null || (_todaysProgress!.waterIntake ?? 0) == 0) return 0.0;
    return (_todaysProgress!.waterIntake! / _waterGoal).clamp(0.0, 1.0);
  }

  // Initialize progress data
  Future<void> initializeProgress() async {
    try {
      debugPrint('📊 ProgressProvider: Initializing progress data');
      _isLoading = true;
      notifyListeners();

      final userId = _authService.currentUserId;
      if (userId == null) {
        debugPrint('⚠️ ProgressProvider: No user ID found');
        _isLoading = false;
        notifyListeners();
        return;
      }

      // Load today's progress
      await loadTodaysProgress();
      await _loadWaterGoal();
      
      // Load history (mocking/stubbing for now as we focus on today)
      // _progressHistory = await _firestoreService.getProgressHistory(userId); 

      _isLoading = false;
      debugPrint('✅ ProgressProvider: Progress initialized');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ ProgressProvider: Initialization error - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load today's progress
  Future<void> loadTodaysProgress() async {
    try {
      final userId = _authService.currentUserId;
      if (userId == null) return;

      final today = DateTime.now();
      final dateStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
      
      // Try local storage first
      final progressJson = await _localStorage.getDailyProgress(dateStr);
      
      if (progressJson != null) {
        _todaysProgress = ProgressModel.fromJson(progressJson);
      } else {
         _todaysProgress = null;
      }
      
      debugPrint('📊 ProgressProvider: Today\'s progress loaded: ${_todaysProgress?.steps ?? 0} steps');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ ProgressProvider: Failed to load today\'s progress - $e');
    }
  }

  Future<void> _loadWaterGoal() async {
    final prefs = await SharedPreferences.getInstance();
    _waterGoal = prefs.getInt('water_goal') ?? 2000;
  }

  Future<void> setWaterGoal(int goal) async {
    _waterGoal = goal;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('water_goal', goal);
    
    // Reschedule water reminders (every 2 hours)
    await NotificationService().scheduleWaterReminders();
    
    notifyListeners();
  }

  // Automation State
  bool _isAutoTracking = false;
  Timer? _autoStepTimer;
  Timer? _autoWaterTimer;

  bool get isAutoTracking => _isAutoTracking;

  // Toggle Automation
  void toggleAutoTracking() {
    if (_isAutoTracking) {
      stopAutoTracking();
    } else {
      startAutoTracking();
    }
  }

  // Start Automation
  void startAutoTracking() {
    if (_isAutoTracking) return;
    
    debugPrint('🤖 ProgressProvider: Starting Smart Automation');
    _isAutoTracking = true;
    notifyListeners();

    // 1. Auto Steps (Simulate walking every 3 seconds)
    _autoStepTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _logAutoSteps();
    });

    // 2. Smart Hydration (Every hour)
    _autoWaterTimer = Timer.periodic(const Duration(hours: 1), (timer) {
      final now = DateTime.now();
      // Only log between 8 AM and 10 PM
      if (now.hour >= 8 && now.hour <= 22) {
        logProgress(waterIntake: (_todaysProgress?.waterIntake ?? 0) + 250);
        debugPrint('💧 Smart Hydration: Added 250ml water');
      }
    });
  }

  // Stop Automation
  void stopAutoTracking() {
    if (!_isAutoTracking) return;
    
    debugPrint('🛑 ProgressProvider: Stopping Smart Automation');
    _isAutoTracking = false;
    _autoStepTimer?.cancel();
    _autoWaterTimer?.cancel();
    _autoStepTimer = null;
    _autoWaterTimer = null;
    notifyListeners();
  }

  // Internal: Log simulated steps
  void _logAutoSteps() {
    // Add random steps between 10-30 every 3 seconds
    // This simulates a brisk walk
    final currentSteps = _todaysProgress?.steps ?? 0;
    final newSteps = currentSteps + 15; // Fixed increment for stability
    
    // Approx 0.04 calories per step
    final currentCalories = _todaysProgress?.caloriesBurned ?? 0;
    final newCalories = currentCalories + 1;

    logProgress(
      steps: newSteps,
      caloriesBurned: newCalories,
    );
  }

  // Start Walking Session
  void startTracking() {
    if (_isTracking) return;
    debugPrint('🚶 ProgressProvider: Starting walk tracking');
    _isTracking = true;
    _sessionStartTime = DateTime.now();
    _sessionDurationSeconds = 0;
    
    _trackingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _sessionDurationSeconds++;
      if (_sessionDurationSeconds % 5 == 0) {
        _updateWebEstimatedSteps(); 
      }
      notifyListeners();
    });
    notifyListeners();
  }

  // Stop Walking Session
  void stopTracking() {
    if (!_isTracking) return;
    debugPrint('🛑 ProgressProvider: Stopping walk tracking');
    _isTracking = false;
    _trackingTimer?.cancel();
    _trackingTimer = null;
    
    _updateWebEstimatedSteps();
    _sessionDurationSeconds = 0;
    _sessionStartTime = null;
    notifyListeners();
  }

  // Estimate steps based on time
  Future<void> _updateWebEstimatedSteps() async {
    // Default or fetch height
    double heightCm = 175.0; 
    final user = await _localStorage.getUser();
    if (user != null) {
      heightCm = user.height;
    }
    
    final stepLengthMeters = (heightCm * 0.415) / 100;
    const double speedMps = 1.39; // 5 km/h
    
    if (_sessionStartTime == null) return;
    
    // Total distance based on current session duration
    // Actually, we should accumulate. But for simple demo:
    // We increment based on interval.
    // Let's use the method logic:
    // Every 5 seconds we call this.
    // We add 5 seconds worth of steps.
    
    const distanceInInterval = speedMps * 5; 
    final stepsInInterval = (distanceInInterval / stepLengthMeters).round();
    
    int currentSteps = _todaysProgress?.steps ?? 0;
    int newSteps = currentSteps + stepsInInterval;
    int newCalories = (newSteps * 0.04).round();
    
    logProgress(
      steps: newSteps,
      caloriesBurned: newCalories,
    );
  }

  // Log daily progress
  Future<bool> logProgress({
    double? weight,
    int? caloriesConsumed,
    int? caloriesBurned,
    int? waterIntake,
    int? steps,
    bool? workoutCompleted,
    String? notes,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final userId = _authService.currentUserId;
      if (userId == null) {
        _error = 'User not logged in';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final today = DateTime.now();
      final dateStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      // Create or update progress
      if (_todaysProgress == null) {
        _todaysProgress = ProgressModel(
          id: dateStr,
          userId: userId,
          date: today,
          weight: weight,
          caloriesConsumed: caloriesConsumed, // New entry
          caloriesBurned: caloriesBurned,
          waterIntake: waterIntake, // New entry
          steps: steps,
          workoutCompleted: workoutCompleted ?? false,
          notes: notes,
        );
      } else {
        // Accumulate values for water and calories if they are provided
        // For weight and steps, we usually update to the latest known value
        
        int? newCaloriesConsumed = _todaysProgress!.caloriesConsumed;
        if (caloriesConsumed != null) {
          newCaloriesConsumed = (newCaloriesConsumed ?? 0) + caloriesConsumed;
        }

        int? newWaterIntake = _todaysProgress!.waterIntake;
        if (waterIntake != null) {
          newWaterIntake = (newWaterIntake ?? 0) + waterIntake;
        }

        _todaysProgress = _todaysProgress!.copyWith(
          weight: weight ?? _todaysProgress!.weight, // Update weight
          caloriesConsumed: newCaloriesConsumed,     // Accumulate calories
          caloriesBurned: caloriesBurned ?? _todaysProgress!.caloriesBurned,
          waterIntake: newWaterIntake,               // Accumulate water
          steps: steps ?? _todaysProgress!.steps,    // Update steps (usually reading from sensor or total)
          workoutCompleted: workoutCompleted ?? _todaysProgress!.workoutCompleted,
          notes: notes ?? _todaysProgress!.notes,
        );
      }

      // Save to Firestore (MockStub)
      await _firestoreService.saveProgress(_todaysProgress!);
      
      // Save to Local Storage (Actual Persistence)
      await _localStorage.saveDailyProgress(_todaysProgress!.toJson());

      // Refresh history
      // await initializeProgress(); // Avoid full re-init to prevent flickering/loops

      _isLoading = false;
      debugPrint('✅ ProgressProvider: Progress logged successfully: $steps steps');
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('❌ ProgressProvider: Failed to log progress - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update PR (Personal Record)
  Future<bool> updatePR({
    double? benchPress,
    double? squat,
    double? deadlift,
  }) async {
    try {
      debugPrint('📊 ProgressProvider: Updating PR');
      
      final userId = _authService.currentUserId;
      if (userId == null) return false;

      final today = DateTime.now();
      final dateStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      if (_todaysProgress == null) {
        _todaysProgress = ProgressModel(
          id: dateStr,
          userId: userId,
          date: today,
          benchPressPR: benchPress,
          squatPR: squat,
          deadliftPR: deadlift,
        );
      } else {
        _todaysProgress = _todaysProgress!.copyWith(
          benchPressPR: benchPress ?? _todaysProgress!.benchPressPR,
          squatPR: squat ?? _todaysProgress!.squatPR,
          deadliftPR: deadlift ?? _todaysProgress!.deadliftPR,
        );
      }

      await _firestoreService.saveProgress(_todaysProgress!);
      // await initializeProgress();

      debugPrint('✅ ProgressProvider: PR updated successfully');
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('❌ ProgressProvider: Failed to update PR - $e');
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Update body measurements
  Future<bool> updateMeasurements({
    double? chest,
    double? waist,
    double? arms,
    double? legs,
  }) async {
    try {
      debugPrint('📊 ProgressProvider: Updating measurements');
      
      final userId = _authService.currentUserId;
      if (userId == null) return false;

      final today = DateTime.now();
      final dateStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      if (_todaysProgress == null) {
        _todaysProgress = ProgressModel(
          id: dateStr,
          userId: userId,
          date: today,
          chest: chest,
          waist: waist,
          arms: arms,
          legs: legs,
        );
      } else {
        _todaysProgress = _todaysProgress!.copyWith(
          chest: chest ?? _todaysProgress!.chest,
          waist: waist ?? _todaysProgress!.waist,
          arms: arms ?? _todaysProgress!.arms,
          legs: legs ?? _todaysProgress!.legs,
        );
      }

      await _firestoreService.saveProgress(_todaysProgress!);
      // await initializeProgress();

      debugPrint('✅ ProgressProvider: Measurements updated successfully');
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('❌ ProgressProvider: Failed to update measurements - $e');
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Get weight history for charts
  List<Map<String, dynamic>> getWeightHistory({int days = 30}) {
    return _progressHistory
        .where((p) => p.weight != null)
        .take(days)
        .map((p) => {
              'date': p.date,
              'weight': p.weight,
            })
        .toList()
        .reversed
        .toList();
  }

  // Get calorie history for charts
  List<Map<String, dynamic>> getCalorieHistory({int days = 7}) {
    return _progressHistory
        .where((p) => p.caloriesConsumed != null || p.caloriesBurned != null)
        .take(days)
        .map((p) => {
              'date': p.date,
              'consumed': p.caloriesConsumed ?? 0,
              'burned': p.caloriesBurned ?? 0,
            })
        .toList()
        .reversed
        .toList();
  }

  // Get water intake history for charts
  List<Map<String, dynamic>> getWaterHistory({int days = 7}) {
    return _progressHistory
        .where((p) => p.waterIntake != null)
        .take(days)
        .map((p) => {
              'date': p.date,
              'water': p.waterIntake,
            })
        .toList()
        .reversed
        .toList();
  }

  // Get steps history for charts
  List<Map<String, dynamic>> getStepsHistory({int days = 7}) {
    return _progressHistory
        .where((p) => p.steps != null && p.steps! > 0)
        .take(days)
        .map((p) => {
              'date': p.date,
              'steps': p.steps,
            })
        .toList()
        .reversed
        .toList();
  }

  // Get Highest PRs
  Map<String, double> getHighestPRs() {
    double bench = _todaysProgress?.benchPressPR ?? 0;
    double squat = _todaysProgress?.squatPR ?? 0;
    double deadlift = _todaysProgress?.deadliftPR ?? 0;

    for (var p in _progressHistory) {
      if ((p.benchPressPR ?? 0) > bench) bench = p.benchPressPR!;
      if ((p.squatPR ?? 0) > squat) squat = p.squatPR!;
      if ((p.deadliftPR ?? 0) > deadlift) deadlift = p.deadliftPR!;
    }

    return {
      'benchPress': bench,
      'squat': squat,
      'deadlift': deadlift,
    };
  }

  // ==================== ADVANCED ANALYTICS (PREMIUM) ====================

  // Calculate Daily Fitness Score (0-100)
  int calculateFitnessScore() {
    if (_todaysProgress == null) return 0;
    
    double score = 0;
    
    // 1. Steps Score (Max 40 points)
    // Goal: 10,000 steps
    final steps = _todaysProgress!.steps ?? 0;
    score += (steps / 10000 * 40).clamp(0, 40);
    
    // 2. Workout Completion (Max 30 points)
    if (_todaysProgress!.workoutCompleted) {
      score += 30;
    }
    
    // 3. Water Intake (Max 15 points)
    // Goal: 2000ml (approx 8 glasses)
    final water = _todaysProgress!.waterIntake ?? 0;
    score += (water / 2000 * 15).clamp(0, 15);
    
    // 4. Calories Burned (Max 15 points)
    // Goal: 500 kcal
    final calories = _todaysProgress!.caloriesBurned ?? 0;
    score += (calories / 500 * 15).clamp(0, 15);
    
    return score.round();
  }
  
  // Calculate Streaks
  Map<String, int> calculateStreaks() {
    // Basic implementation: Check consecutive days in history
    int workoutStreak = 0;
    int stepStreak = 0;
    
    // If today has workout, start with 1
    if (_todaysProgress?.workoutCompleted == true) {
      workoutStreak = 1;
    }
    
    // Iterate history descending (yesterday backwards)
    if (_progressHistory.isNotEmpty) {
      // Logic would be more complex to check consecutives, simpler for now:
      // workoutStreak += _progressHistory.takeWhile((p) => p.workoutCompleted).length;
    }
    
    return {
      'workout': workoutStreak,
      'steps': stepStreak, 
      'water': 0
    };
  }

  // Generate Rules-Based Insights
  List<String> generateInsights() {
    final insights = <String>[];
    
    final score = calculateFitnessScore();
    final steps = _todaysProgress?.steps ?? 0;
    final water = _todaysProgress?.waterIntake ?? 0;
    
    // Score based
    if (score >= 80) {
      insights.add("🌟 Outstanding form! You're crushing almost all your goals today.");
    } else if (score < 40) {
      insights.add("💪 Don't give up! A 15-minute walk could boost your score immediately.");
    }
    
    // Steps
    if (steps > 8000) {
      insights.add("👟 Great step count! You're more active than 80% of users today.");
    }
    
    // Water
    if (water < 1000) {
      insights.add("💧 Hydration alert: You're below 50% of your water goal.");
    }
    
    // Time based
    final hour = DateTime.now().hour;
    if (hour > 20 && steps < 5000) {
      insights.add("🌙 Evening tip: Light stretching helps recovery even if you missed your step goal.");
    }

    if (insights.isEmpty) {
      insights.add("📊 Keep tracking to unlock personalized insights!");
    }
    
    return insights;
  }

  // Get average water intake
  double getAverageWaterIntake({int days = 7}) {
    final waterData = _progressHistory
        .where((p) => p.waterIntake != null)
        .take(days)
        .toList();

    if (waterData.isEmpty) return 0;

    final total = waterData.fold<int>(0, (sum, p) => sum + (p.waterIntake ?? 0));
    return total / waterData.length;
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
