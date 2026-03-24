class MealModel {
  final String id;
  final String name;
  final int calories;
  final int protein; // in grams
  final int carbs; // in grams
  final int fats; // in grams
  final String mealType; // Breakfast, Lunch, Dinner, Snack
  final List<String> ingredients;
  final String? imageUrl;

  MealModel({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.mealType,
    required this.ingredients,
    this.imageUrl,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fats': fats,
      'mealType': mealType,
      'ingredients': ingredients,
      'imageUrl': imageUrl,
    };
  }

  // Create from JSON
  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'] as String,
      name: json['name'] as String,
      calories: json['calories'] as int,
      protein: json['protein'] as int,
      carbs: json['carbs'] as int,
      fats: json['fats'] as int,
      mealType: json['mealType'] as String,
      ingredients: List<String>.from(json['ingredients'] as List),
      imageUrl: json['imageUrl'] as String?,
    );
  }

  // Get macros summary
  String get macrosSummary {
    return 'P: ${protein}g | C: ${carbs}g | F: ${fats}g';
  }

  // Get total macros in calories
  int get proteinCalories => protein * 4;
  int get carbsCalories => carbs * 4;
  int get fatsCalories => fats * 9;

  // Verify calories calculation (protein*4 + carbs*4 + fats*9)
  int get calculatedCalories {
    return proteinCalories + carbsCalories + fatsCalories;
  }

  // Get macro percentages
  Map<String, double> get macroPercentages {
    final total = calculatedCalories.toDouble();
    return {
      'protein': (proteinCalories / total * 100),
      'carbs': (carbsCalories / total * 100),
      'fats': (fatsCalories / total * 100),
    };
  }

  @override
  String toString() {
    return 'MealModel(name: $name, calories: $calories, type: $mealType)';
  }
}
