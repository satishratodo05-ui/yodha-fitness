import 'package:flutter/material.dart';
import '../models/nutrition_model.dart';
import '../services/local_storage_service.dart';
import '../utils/constants.dart';
import '../utils/mock_data.dart';

class NutritionProvider with ChangeNotifier {
  final LocalStorageService _localStorage = LocalStorageService();

  List<MealModel> _meals = [];
  bool _isLoading = false;
  String? _error;
  DietMode _dietMode = DietMode.maintenance;
  DietType _dietType = DietType.nonVegetarian;
  int _dailyCalorieGoal = 2000;

  List<MealModel> get meals => _meals;
  bool get isLoading => _isLoading;
  String? get error => _error;
  DietMode get dietMode => _dietMode;
  DietType get dietType => _dietType;
  int get dailyCalorieGoal => _dailyCalorieGoal;

  // Initialize nutrition data based on user level and diet type
  Future<void> initializeNutrition(FitnessLevel level, {DietType? dietType}) async {
    try {
      debugPrint('🍽️ NutritionProvider: Initializing nutrition for ${level.name}');
      _isLoading = true;
      notifyListeners();

      // Load diet type from local storage or use provided
      if (dietType != null) {
        _dietType = dietType;
      } else {
        _dietType = await _localStorage.getDietType();
      }

      // Load meals from mock data based on level and diet type
      _meals = MockData.getMealsByLevelAndDietType(level, _dietType);

      // Load diet mode from local storage
      _dietMode = await _localStorage.getDietMode();

      // Calculate daily calorie goal based on level and diet mode
      _calculateCalorieGoal(level);

      _isLoading = false;
      debugPrint('✅ NutritionProvider: Loaded ${_meals.length} meals for ${_dietType.name}');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ NutritionProvider: Initialization error - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Calculate daily calorie goal
  void _calculateCalorieGoal(FitnessLevel level) {
    // Base calories by level
    int baseCalories = 2000;
    
    switch (level) {
      case FitnessLevel.beginner:
        baseCalories = 1800;
        break;
      case FitnessLevel.intermediate:
        baseCalories = 2200;
        break;
      case FitnessLevel.advanced:
        baseCalories = 2500;
        break;
    }

    // Adjust based on diet mode
    switch (_dietMode) {
      case DietMode.bulk:
        _dailyCalorieGoal = (baseCalories * 1.15).round(); // +15%
        break;
      case DietMode.cut:
        _dailyCalorieGoal = (baseCalories * 0.85).round(); // -15%
        break;
      case DietMode.maintenance:
        _dailyCalorieGoal = baseCalories;
        break;
    }

    debugPrint('🍽️ NutritionProvider: Daily calorie goal - $_dailyCalorieGoal (${_dietMode.name})');
  }

  // Get today's meals
  List<MealModel> getTodaysMeals() {
    // Return all meals for the day
    return _meals;
  }

  // Get meals by type
  List<MealModel> getMealsByType(String mealType) {
    return _meals.where((meal) => meal.mealType == mealType).toList();
  }

  // Get total calories for today
  int getTotalCalories() {
    return _meals.fold(0, (sum, meal) => sum + meal.calories);
  }

  // Get total protein for today
  int getTotalProtein() {
    return _meals.fold(0, (sum, meal) => sum + meal.protein);
  }

  // Get total carbs for today
  int getTotalCarbs() {
    return _meals.fold(0, (sum, meal) => sum + meal.carbs);
  }

  // Get total fats for today
  int getTotalFats() {
    return _meals.fold(0, (sum, meal) => sum + meal.fats);
  }

  // Get calorie progress (0.0 to 1.0)
  double getCalorieProgress() {
    final total = getTotalCalories();
    return (total / _dailyCalorieGoal).clamp(0.0, 1.0);
  }

  // Check if calorie goal is met
  bool get isCalorieGoalMet {
    return getTotalCalories() >= _dailyCalorieGoal;
  }

  // Get macro breakdown percentages
  Map<String, double> getMacroBreakdown() {
    final totalProtein = getTotalProtein();
    final totalCarbs = getTotalCarbs();
    final totalFats = getTotalFats();

    final proteinCals = totalProtein * 4;
    final carbsCals = totalCarbs * 4;
    final fatsCals = totalFats * 9;
    final total = proteinCals + carbsCals + fatsCals;

    if (total == 0) {
      return {'protein': 0, 'carbs': 0, 'fats': 0};
    }

    return {
      'protein': (proteinCals / total * 100),
      'carbs': (carbsCals / total * 100),
      'fats': (fatsCals / total * 100),
    };
  }

  // Update diet mode
  Future<void> updateDietMode(DietMode mode, FitnessLevel level) async {
    try {
      debugPrint('🍽️ NutritionProvider: Updating diet mode to ${mode.name}');
      _dietMode = mode;
      await _localStorage.saveDietMode(mode);
      _calculateCalorieGoal(level);
      debugPrint('✅ NutritionProvider: Diet mode updated');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ NutritionProvider: Failed to update diet mode - $e');
      _error = e.toString();
      notifyListeners();
    }
  }

  // Update diet type
  Future<void> updateDietType(DietType type, FitnessLevel level) async {
    try {
      debugPrint('🍽️ NutritionProvider: Updating diet type to ${type.name}');
      _dietType = type;
      await _localStorage.saveDietType(type);
      
      // Reload meals with new diet type
      _meals = MockData.getMealsByLevelAndDietType(level, _dietType);
      
      debugPrint('✅ NutritionProvider: Diet type updated, loaded ${_meals.length} meals');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ NutritionProvider: Failed to update diet type - $e');
      _error = e.toString();
      notifyListeners();
    }
  }

  // Get meal by ID
  MealModel? getMealById(String id) {
    try {
      return _meals.firstWhere((meal) => meal.id == id);
    } catch (e) {
      debugPrint('⚠️ NutritionProvider: Meal not found - $id');
      return null;
    }
  }

  // Get grocery list (all unique ingredients)
  List<String> getGroceryList() {
    final Set<String> ingredients = {};
    for (var meal in _meals) {
      ingredients.addAll(meal.ingredients);
    }
    return ingredients.toList()..sort();
  }

  // Refresh nutrition data (when level changes)
  Future<void> refreshNutrition(FitnessLevel level) async {
    await initializeNutrition(level);
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
