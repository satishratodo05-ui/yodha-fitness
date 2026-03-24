import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:yodha_fitness/models/step_data.dart';
import 'package:yodha_fitness/services/notification_service.dart';

class StepProvider extends ChangeNotifier {
  static const String _historyKey = 'step_history';
  static const String _goalKey = 'daily_step_goal';
  static const String _lastDateKey = 'last_step_date';
  static const String _baselineStepsKey = 'baseline_boot_steps';

  int _todaySteps = 0;
  int _dailyGoal = 10000;
  List<StepData> _history = [];
  bool _isInit = false;
  String? _error;
  
  // Track continuous steps
  int _savedDeviceSteps = 0;
  DateTime _lastActiveTime = DateTime.now();

  StreamSubscription<StepCount>? _stepCountStream;

  int get todaySteps => _todaySteps;
  int get dailyGoal => _dailyGoal;
  List<StepData> get history => _history;
  bool get isInit => _isInit;
  String? get error => _error;

  double get completionPercentage => _todaySteps / _dailyGoal;
  double get caloriesBurned => _todaySteps * 0.04; // roughly 0.04 calories per step
  double get distanceWalkedKm => _todaySteps * 0.0008; // roughly 0.8 meters per step

  StepProvider() {
    _init();
  }

  Future<void> _init() async {
    if (_isInit) return;
    try {
      await _loadLocalData();
      await requestPermissions();
      _isInit = true;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to initialize step counter: $e';
      notifyListeners();
    }
  }

  Future<void> requestPermissions() async {
    if (kIsWeb) {
      _error = 'Step counting is not supported on Web';
      notifyListeners();
      return;
    }

    PermissionStatus status = await Permission.activityRecognition.request();
    if (status.isGranted) {
      _startListening();
    } else {
      _error = 'Activity Recognition permission denied';
      notifyListeners();
    }
  }

  void _startListening() {
    try {
      _stepCountStream = Pedometer.stepCountStream.listen(
        _onStepCount,
        onError: _onStepCountError,
        cancelOnError: true,
      );
    } catch (e) {
      _error = 'Error starting pedometer: $e';
      notifyListeners();
    }
  }

  void _onStepCountError(error) {
    _error = 'Pedometer error: $error';
    notifyListeners();
  }

  Future<void> _onStepCount(StepCount event) async {
    final now = DateTime.now();
    final prefs = await SharedPreferences.getInstance();
    
    String todayDate = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    String savedDate = prefs.getString(_lastDateKey) ?? todayDate;
    
    int baseline = prefs.getInt(_baselineStepsKey) ?? event.steps;

    // Check if it's a new day
    if (savedDate != todayDate) {
      // Save yesterday's steps to history
      _saveHistory(savedDate, _todaySteps);
      
      // Reset for today
      baseline = event.steps;
      _todaySteps = 0;
      prefs.setString(_lastDateKey, todayDate);
      prefs.setInt(_baselineStepsKey, baseline);
    } else if (event.steps < baseline) {
      // Phone was rebooted (step count reset to 0 in hardware)
      baseline = 0;
      prefs.setInt(_baselineStepsKey, baseline);
    } else {
      // Valid step count increment
      int newSteps = event.steps - baseline;
      
      // Very basic noise filtering (if immense impossible jump)
      if (newSteps - _todaySteps > 10000 && _todaySteps != 0) {
         // Probably an error or time jump, ignore
      } else {
         _todaySteps = newSteps;
      }
    }
    
    // Notifications & Goals logic
    if (_todaySteps >= _dailyGoal && _savedDeviceSteps < _dailyGoal) {
       NotificationService().showNotification(
         id: 99, 
         title: 'Goal Achieved! 🎉', 
         body: 'You reached your daily goal of $_dailyGoal steps!'
       );
    }

    _savedDeviceSteps = _todaySteps;
    _lastActiveTime = now;
    
    notifyListeners();
    _saveCurrentState();
  }

  Future<void> _saveHistory(String dateStr, int steps) async {
    final date = DateTime.parse(dateStr);
    _history.insert(0, StepData(date: date, steps: steps, goal: _dailyGoal));
    
    if (_history.length > 30) {
      _history = _history.sublist(0, 30); // Keep last 30 days
    }
    
    final prefs = await SharedPreferences.getInstance();
    List<String> historyStrings = _history.map((e) => e.toJson()).toList();
    await prefs.setStringList(_historyKey, historyStrings);
  }

  Future<void> _loadLocalData() async {
    final prefs = await SharedPreferences.getInstance();
    
    if (prefs.containsKey(_goalKey)) {
      _dailyGoal = prefs.getInt(_goalKey)!;
    }
    
    if (prefs.containsKey(_historyKey)) {
      List<String> list = prefs.getStringList(_historyKey)!;
      _history = list.map((e) => StepData.fromJson(e)).toList();
    }
    
    // Fallback load in case pedometer stream hasn't fired yet
    final now = DateTime.now();
    String todayDate = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    String savedDate = prefs.getString(_lastDateKey) ?? todayDate;
    
    if (savedDate == todayDate) {
       _todaySteps = prefs.getInt('saved_today_steps') ?? 0;
       _savedDeviceSteps = _todaySteps;
    }
  }
  
  Future<void> _saveCurrentState() async {
     final prefs = await SharedPreferences.getInstance();
     await prefs.setInt('saved_today_steps', _todaySteps);
  }

  Future<void> setDailyGoal(int newGoal) async {
    _dailyGoal = newGoal;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_goalKey, newGoal);
    notifyListeners();
  }

  @override
  void dispose() {
    _stepCountStream?.cancel();
    super.dispose();
  }
}
