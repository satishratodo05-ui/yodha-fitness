import '../models/workout_model.dart';
import '../models/exercise_model.dart';
import '../models/nutrition_model.dart';
import 'constants.dart';

class MockData {
  // ==================== BEGINNER WORKOUTS ====================
  
  static List<WorkoutModel> getBeginnerWorkouts() {
    return [
      WorkoutModel(
        id: 'beginner_day1',
        name: 'Full Body Basics - Day 1',
        duration: 20,
        level: FitnessLevel.beginner,
        muscleGroup: MuscleGroup.fullBody,
        dayOfWeek: 1,
                exercises: [
          ExerciseModel(
            id: 'ex1',
            name: 'Bodyweight Squats',
            sets: 3,
            reps: 12,
            restSeconds: 60,
            instructions: [
              'Stand with feet shoulder-width apart',
              'Lower your body by bending knees',
              'Keep chest up and back straight',
              'Push through heels to return to start',
            ],
            difficulty: 'Beginner',
                      ),
          ExerciseModel(
            id: 'ex2',
            name: 'Push-ups (Knee)',
            sets: 3,
            reps: 10,
            restSeconds: 60,
            instructions: [
              'Start in plank position on knees',
              'Lower chest to ground',
              'Keep core engaged',
              'Push back up to start',
            ],
            difficulty: 'Beginner',
                      ),
          ExerciseModel(
            id: 'ex3',
            name: 'Plank Hold',
            sets: 3,
            reps: 30,
            restSeconds: 60,
            instructions: [
              'Start in forearm plank position',
              'Keep body in straight line',
              'Engage core and glutes',
              'Hold for 30 seconds',
            ],
            difficulty: 'Beginner',
                      ),
        ],
      ),
      WorkoutModel(
        id: 'beginner_day2',
        name: 'Cardio & Core - Day 2',
        duration: 25,
        level: FitnessLevel.beginner,
        muscleGroup: MuscleGroup.core,
        dayOfWeek: 2,
                exercises: [
          ExerciseModel(
            id: 'ex4',
            name: 'Jumping Jacks',
            sets: 3,
            reps: 20,
            restSeconds: 45,
            instructions: [
              'Start with feet together',
              'Jump feet apart while raising arms',
              'Jump back to start position',
              'Maintain steady rhythm',
            ],
            difficulty: 'Beginner',
          ),
          ExerciseModel(
            id: 'ex5',
            name: 'Bicycle Crunches',
            sets: 3,
            reps: 15,
            restSeconds: 60,
            instructions: [
              'Lie on back with hands behind head',
              'Bring opposite elbow to knee',
              'Alternate sides in cycling motion',
              'Keep lower back pressed to floor',
            ],
            difficulty: 'Beginner',
          ),
          ExerciseModel(
            id: 'ex6',
            name: 'Mountain Climbers',
            sets: 3,
            reps: 20,
            restSeconds: 60,
            instructions: [
              'Start in plank position',
              'Drive knees to chest alternately',
              'Keep hips level',
              'Maintain quick pace',
            ],
            difficulty: 'Beginner',
          ),
        ],
      ),
      WorkoutModel(
        id: 'beginner_day3',
        name: 'Lower Body Focus - Day 3',
        duration: 22,
        level: FitnessLevel.beginner,
        muscleGroup: MuscleGroup.legs,
        dayOfWeek: 3,
                exercises: [
          ExerciseModel(
            id: 'ex7',
            name: 'Lunges',
            sets: 3,
            reps: 10,
            restSeconds: 60,
            instructions: [
              'Step forward with one leg',
              'Lower hips until both knees at 90 degrees',
              'Push back to start position',
              'Alternate legs',
            ],
            difficulty: 'Beginner',
          ),
          ExerciseModel(
            id: 'ex8',
            name: 'Glute Bridges',
            sets: 3,
            reps: 15,
            restSeconds: 60,
            instructions: [
              'Lie on back with knees bent',
              'Lift hips toward ceiling',
              'Squeeze glutes at top',
              'Lower back down',
            ],
            difficulty: 'Beginner',
          ),
          ExerciseModel(
            id: 'ex9',
            name: 'Calf Raises',
            sets: 3,
            reps: 20,
            restSeconds: 45,
            instructions: [
              'Stand with feet hip-width apart',
              'Rise up on toes',
              'Hold briefly at top',
              'Lower back down',
            ],
            difficulty: 'Beginner',
          ),
        ],
      ),
    ];
  }

  // ==================== INTERMEDIATE WORKOUTS ====================
  
  static List<WorkoutModel> getIntermediateWorkouts() {
    return [
      WorkoutModel(
        id: 'inter_chest',
        name: 'Chest Day',
        duration: 35,
        level: FitnessLevel.intermediate,
        muscleGroup: MuscleGroup.chest,
        dayOfWeek: 1,
                exercises: [
          ExerciseModel(
            id: 'ex10',
            name: 'Barbell Bench Press',
            sets: 4,
            reps: 10,
            restSeconds: 90,
            instructions: [
              'Lie on bench with feet flat',
              'Grip bar slightly wider than shoulders',
              'Lower bar to chest',
              'Press back up explosively',
            ],
            difficulty: 'Intermediate',
                      ),
          ExerciseModel(
            id: 'ex11',
            name: 'Incline Dumbbell Press',
            sets: 3,
            reps: 12,
            restSeconds: 75,
            instructions: [
              'Set bench to 30-45 degree incline',
              'Press dumbbells up from chest',
              'Control the descent',
              'Focus on upper chest',
            ],
            difficulty: 'Intermediate',
          ),
          ExerciseModel(
            id: 'ex12',
            name: 'Cable Flyes',
            sets: 3,
            reps: 15,
            restSeconds: 60,
            instructions: [
              'Set cables to chest height',
              'Bring handles together in front',
              'Squeeze chest at peak',
              'Control the return',
            ],
            difficulty: 'Intermediate',
          ),
          ExerciseModel(
            id: 'ex13',
            name: 'Push-ups',
            sets: 3,
            reps: 20,
            restSeconds: 60,
            instructions: [
              'Standard push-up position',
              'Lower chest to ground',
              'Push back up',
              'Maintain straight body line',
            ],
            difficulty: 'Intermediate',
          ),
        ],
      ),
      WorkoutModel(
        id: 'inter_back',
        name: 'Back Day',
        duration: 38,
        level: FitnessLevel.intermediate,
        muscleGroup: MuscleGroup.back,
        dayOfWeek: 2,
                exercises: [
          ExerciseModel(
            id: 'ex14',
            name: 'Deadlifts',
            sets: 4,
            reps: 8,
            restSeconds: 120,
            instructions: [
              'Stand with feet hip-width apart',
              'Grip bar outside legs',
              'Lift by extending hips and knees',
              'Keep back straight throughout',
            ],
            difficulty: 'Intermediate',
          ),
          ExerciseModel(
            id: 'ex15',
            name: 'Pull-ups',
            sets: 4,
            reps: 8,
            restSeconds: 90,
            instructions: [
              'Hang from bar with overhand grip',
              'Pull up until chin over bar',
              'Lower with control',
              'Full extension at bottom',
            ],
            difficulty: 'Intermediate',
          ),
          ExerciseModel(
            id: 'ex16',
            name: 'Barbell Rows',
            sets: 4,
            reps: 10,
            restSeconds: 75,
            instructions: [
              'Bend at hips with slight knee bend',
              'Pull bar to lower chest',
              'Squeeze shoulder blades',
              'Lower with control',
            ],
            difficulty: 'Intermediate',
          ),
        ],
      ),
      WorkoutModel(
        id: 'inter_legs',
        name: 'Leg Day',
        duration: 40,
        level: FitnessLevel.intermediate,
        muscleGroup: MuscleGroup.legs,
        dayOfWeek: 3,
                exercises: [
          ExerciseModel(
            id: 'ex17',
            name: 'Barbell Squats',
            sets: 4,
            reps: 10,
            restSeconds: 120,
            instructions: [
              'Bar on upper back',
              'Squat down until thighs parallel',
              'Drive through heels',
              'Keep chest up',
            ],
            difficulty: 'Intermediate',
          ),
          ExerciseModel(
            id: 'ex18',
            name: 'Leg Press',
            sets: 4,
            reps: 12,
            restSeconds: 90,
            instructions: [
              'Feet shoulder-width on platform',
              'Lower weight with control',
              'Press back up',
              'Don\'t lock knees',
            ],
            difficulty: 'Intermediate',
          ),
          ExerciseModel(
            id: 'ex19',
            name: 'Romanian Deadlifts',
            sets: 3,
            reps: 12,
            restSeconds: 75,
            instructions: [
              'Hold bar at hip level',
              'Hinge at hips, slight knee bend',
              'Lower bar to mid-shin',
              'Return to start',
            ],
            difficulty: 'Intermediate',
          ),
        ],
      ),
      WorkoutModel(
        id: 'inter_arms',
        name: 'Arms Day',
        duration: 32,
        level: FitnessLevel.intermediate,
        muscleGroup: MuscleGroup.arms,
        dayOfWeek: 4,
                exercises: [
          ExerciseModel(
            id: 'ex20',
            name: 'Barbell Curls',
            sets: 4,
            reps: 12,
            restSeconds: 60,
            instructions: [
              'Stand with bar at arms length',
              'Curl bar up to shoulders',
              'Squeeze biceps at top',
              'Lower with control',
            ],
            difficulty: 'Intermediate',
          ),
          ExerciseModel(
            id: 'ex21',
            name: 'Tricep Dips',
            sets: 4,
            reps: 12,
            restSeconds: 60,
            instructions: [
              'Hands on parallel bars',
              'Lower body by bending elbows',
              'Push back up',
              'Keep elbows close to body',
            ],
            difficulty: 'Intermediate',
          ),
          ExerciseModel(
            id: 'ex22',
            name: 'Hammer Curls',
            sets: 3,
            reps: 15,
            restSeconds: 60,
            instructions: [
              'Hold dumbbells with neutral grip',
              'Curl up keeping palms facing',
              'Squeeze at top',
              'Lower slowly',
            ],
            difficulty: 'Intermediate',
          ),
        ],
      ),
    ];
  }

  // ==================== ADVANCED WORKOUTS ====================
  
  static List<WorkoutModel> getAdvancedWorkouts() {
    return [
      WorkoutModel(
        id: 'adv_push',
        name: 'Push Day (PPL)',
        duration: 50,
        level: FitnessLevel.advanced,
        muscleGroup: MuscleGroup.chest,
        dayOfWeek: 1,
                exercises: [
          ExerciseModel(
            id: 'ex23',
            name: 'Barbell Bench Press',
            sets: 5,
            reps: 5,
            restSeconds: 180,
            instructions: [
              'Heavy weight, low reps',
              'Focus on explosive power',
              'Full range of motion',
              'Spotter recommended',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex24',
            name: 'Overhead Press',
            sets: 4,
            reps: 8,
            restSeconds: 120,
            instructions: [
              'Press bar overhead from shoulders',
              'Lock out at top',
              'Control descent',
              'Keep core tight',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex25',
            name: 'Incline Dumbbell Press',
            sets: 4,
            reps: 10,
            restSeconds: 90,
            instructions: [
              'Upper chest focus',
              'Full stretch at bottom',
              'Press to lockout',
              'Control the weight',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex26',
            name: 'Lateral Raises',
            sets: 4,
            reps: 15,
            restSeconds: 60,
            instructions: [
              'Raise dumbbells to shoulder height',
              'Lead with elbows',
              'Slight bend in elbows',
              'Control the descent',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex27',
            name: 'Tricep Pushdowns',
            sets: 4,
            reps: 15,
            restSeconds: 60,
            instructions: [
              'Cable attachment at chest height',
              'Push down to full extension',
              'Squeeze triceps',
              'Slow return',
            ],
            difficulty: 'Advanced',
          ),
        ],
      ),
      WorkoutModel(
        id: 'adv_pull',
        name: 'Pull Day (PPL)',
        duration: 55,
        level: FitnessLevel.advanced,
        muscleGroup: MuscleGroup.back,
        dayOfWeek: 2,
                exercises: [
          ExerciseModel(
            id: 'ex28',
            name: 'Deadlifts',
            sets: 5,
            reps: 5,
            restSeconds: 180,
            instructions: [
              'Heavy compound movement',
              'Perfect form essential',
              'Full body tension',
              'Explosive pull',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex29',
            name: 'Weighted Pull-ups',
            sets: 4,
            reps: 8,
            restSeconds: 120,
            instructions: [
              'Add weight with belt',
              'Full range of motion',
              'Chin over bar',
              'Control descent',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex30',
            name: 'Barbell Rows',
            sets: 4,
            reps: 10,
            restSeconds: 90,
            instructions: [
              'Pull to lower chest',
              'Squeeze shoulder blades',
              'Keep back straight',
              'Controlled movement',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex31',
            name: 'Face Pulls',
            sets: 4,
            reps: 15,
            restSeconds: 60,
            instructions: [
              'Cable at face height',
              'Pull to face',
              'External rotation',
              'Rear delt focus',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex32',
            name: 'Barbell Curls',
            sets: 4,
            reps: 12,
            restSeconds: 60,
            instructions: [
              'Strict form',
              'No swinging',
              'Full contraction',
              'Slow negative',
            ],
            difficulty: 'Advanced',
          ),
        ],
      ),
      WorkoutModel(
        id: 'adv_legs',
        name: 'Leg Day (PPL)',
        duration: 60,
        level: FitnessLevel.advanced,
        muscleGroup: MuscleGroup.legs,
        dayOfWeek: 3,
                exercises: [
          ExerciseModel(
            id: 'ex33',
            name: 'Barbell Squats',
            sets: 5,
            reps: 5,
            restSeconds: 180,
            instructions: [
              'Heavy weight, perfect form',
              'Depth below parallel',
              'Drive through heels',
              'Brace core',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex34',
            name: 'Romanian Deadlifts',
            sets: 4,
            reps: 8,
            restSeconds: 120,
            instructions: [
              'Hamstring focus',
              'Hip hinge movement',
              'Feel the stretch',
              'Controlled tempo',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex35',
            name: 'Leg Press',
            sets: 4,
            reps: 12,
            restSeconds: 90,
            instructions: [
              'Heavy load',
              'Full range of motion',
              'Don\'t lock knees',
              'Explosive push',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex36',
            name: 'Walking Lunges',
            sets: 4,
            reps: 20,
            restSeconds: 75,
            instructions: [
              'Weighted or bodyweight',
              'Long strides',
              'Knee to 90 degrees',
              'Maintain balance',
            ],
            difficulty: 'Advanced',
          ),
          ExerciseModel(
            id: 'ex37',
            name: 'Calf Raises',
            sets: 5,
            reps: 20,
            restSeconds: 60,
            instructions: [
              'Full stretch at bottom',
              'Peak contraction at top',
              'Slow and controlled',
              'High volume',
            ],
            difficulty: 'Advanced',
          ),
        ],
      ),
    ];
  }

  // ==================== INDIAN DIET NUTRITION DATA ====================
  
  static List<MealModel> getBeginnerMeals() {
    return [
      MealModel(
        id: 'beg_breakfast',
        name: 'Poha with Peanuts',
        calories: 320,
        protein: 10,
        carbs: 55,
        fats: 8,
        mealType: 'Breakfast',
        ingredients: ['Poha (flattened rice) - 60g', 'Peanuts - 15g', 'Onion - 1 small', 'Green chili - 1', 'Curry leaves', 'Lemon juice'],
      ),
      MealModel(
        id: 'beg_mid_morning',
        name: 'Banana with Curd',
        calories: 180,
        protein: 8,
        carbs: 32,
        fats: 3,
        mealType: 'Snack',
        ingredients: ['Banana - 1 medium', 'Curd (dahi) - 150g', 'Honey - 1 tsp'],
      ),
      MealModel(
        id: 'beg_lunch',
        name: 'Dal Rice with Vegetables',
        calories: 450,
        protein: 18,
        carbs: 75,
        fats: 8,
        mealType: 'Lunch',
        ingredients: ['Toor dal - 50g', 'Rice - 100g', 'Mixed vegetables - 100g', 'Roti - 2', 'Ghee - 1 tsp'],
      ),
      MealModel(
        id: 'beg_evening',
        name: 'Sprouts Chaat',
        calories: 200,
        protein: 12,
        carbs: 28,
        fats: 5,
        mealType: 'Snack',
        ingredients: ['Mixed sprouts - 100g', 'Onion - 1 small', 'Tomato - 1', 'Lemon juice', 'Chaat masala'],
      ),
      MealModel(
        id: 'beg_dinner',
        name: 'Chicken Curry with Roti',
        calories: 420,
        protein: 38,
        carbs: 42,
        fats: 12,
        mealType: 'Dinner',
        ingredients: ['Chicken breast - 150g', 'Whole wheat roti - 3', 'Onion-tomato gravy', 'Cucumber salad - 100g'],
      ),
    ];
  }

  static List<MealModel> getIntermediateMeals() {
    return [
      MealModel(
        id: 'int_breakfast',
        name: 'Paneer Paratha with Curd',
        calories: 480,
        protein: 24,
        carbs: 58,
        fats: 16,
        mealType: 'Breakfast',
        ingredients: ['Whole wheat flour - 80g', 'Paneer - 80g', 'Curd - 150g', 'Ghee - 1 tsp', 'Mixed vegetables'],
      ),
      MealModel(
        id: 'int_mid_morning',
        name: 'Protein Lassi',
        calories: 250,
        protein: 28,
        carbs: 22,
        fats: 6,
        mealType: 'Snack',
        ingredients: ['Whey protein - 30g', 'Curd - 200g', 'Banana - 1', 'Cardamom powder', 'Ice'],
      ),
      MealModel(
        id: 'int_lunch',
        name: 'Rajma Chawal with Salad',
        calories: 520,
        protein: 22,
        carbs: 82,
        fats: 10,
        mealType: 'Lunch',
        ingredients: ['Rajma (kidney beans) - 100g', 'Brown rice - 120g', 'Roti - 2', 'Mixed salad - 100g', 'Raita - 100g'],
      ),
      MealModel(
        id: 'int_evening',
        name: 'Boiled Eggs with Chana',
        calories: 280,
        protein: 22,
        carbs: 28,
        fats: 8,
        mealType: 'Snack',
        ingredients: ['Boiled eggs - 3', 'Roasted chana - 30g', 'Green chutney'],
      ),
      MealModel(
        id: 'int_dinner',
        name: 'Fish Curry with Rice',
        calories: 500,
        protein: 42,
        carbs: 52,
        fats: 14,
        mealType: 'Dinner',
        ingredients: ['Fish (rohu/pomfret) - 200g', 'Rice - 100g', 'Coconut-based curry', 'Spinach sabzi - 100g'],
      ),
      MealModel(
        id: 'int_night',
        name: 'Paneer Bhurji',
        calories: 220,
        protein: 20,
        carbs: 8,
        fats: 12,
        mealType: 'Snack',
        ingredients: ['Paneer - 100g', 'Onion - 1', 'Tomato - 1', 'Spices', 'Coriander leaves'],
      ),
    ];
  }

  static List<MealModel> getAdvancedMeals() {
    return [
      MealModel(
        id: 'adv_breakfast',
        name: 'Masala Omelette with Paratha',
        calories: 580,
        protein: 38,
        carbs: 62,
        fats: 20,
        mealType: 'Breakfast',
        ingredients: ['Eggs - 5', 'Whole wheat paratha - 3', 'Onion - 1', 'Tomato - 1', 'Green chili - 2', 'Ghee - 2 tsp'],
      ),
      MealModel(
        id: 'adv_mid_morning',
        name: 'Dry Fruits Protein Shake',
        calories: 420,
        protein: 35,
        carbs: 45,
        fats: 12,
        mealType: 'Snack',
        ingredients: ['Whey protein - 40g', 'Milk - 300ml', 'Almonds - 10', 'Dates - 3', 'Banana - 1', 'Peanut butter - 1 tbsp'],
      ),
      MealModel(
        id: 'adv_lunch',
        name: 'Chicken Biryani with Raita',
        calories: 680,
        protein: 48,
        carbs: 85,
        fats: 18,
        mealType: 'Lunch',
        ingredients: ['Chicken - 200g', 'Basmati rice - 150g', 'Raita - 150g', 'Boiled egg - 1', 'Salad - 100g'],
      ),
      MealModel(
        id: 'adv_post_workout',
        name: 'Chole with Brown Rice',
        calories: 480,
        protein: 24,
        carbs: 72,
        fats: 10,
        mealType: 'Snack',
        ingredients: ['Chickpeas (chole) - 120g', 'Brown rice - 100g', 'Onion - 1', 'Tomato gravy', 'Lemon'],
      ),
      MealModel(
        id: 'adv_evening',
        name: 'Paneer Tikka',
        calories: 350,
        protein: 32,
        carbs: 18,
        fats: 16,
        mealType: 'Snack',
        ingredients: ['Paneer - 150g', 'Curd - 100g', 'Tandoori masala', 'Bell peppers - 50g', 'Onion - 1'],
      ),
      MealModel(
        id: 'adv_dinner',
        name: 'Mutton Curry with Roti',
        calories: 720,
        protein: 52,
        carbs: 68,
        fats: 24,
        mealType: 'Dinner',
        ingredients: ['Mutton - 250g', 'Whole wheat roti - 4', 'Dal - 50g', 'Mixed vegetables - 100g', 'Salad'],
      ),
      MealModel(
        id: 'adv_night',
        name: 'Casein Shake with Almonds',
        calories: 280,
        protein: 32,
        carbs: 18,
        fats: 10,
        mealType: 'Snack',
        ingredients: ['Casein protein - 35g', 'Milk - 250ml', 'Almonds - 15g', 'Cardamom powder'],
      ),
    ];
  }

  // Helper to get workouts by level
  static List<WorkoutModel> getWorkoutsByLevel(FitnessLevel level) {
    switch (level) {
      case FitnessLevel.beginner:
        return getBeginnerWorkouts();
      case FitnessLevel.intermediate:
        return getIntermediateWorkouts();
      case FitnessLevel.advanced:
        return getAdvancedWorkouts();
    }
  }

  // Helper to get meals by level (defaults to non-vegetarian)
  static List<MealModel> getMealsByLevel(FitnessLevel level) {
    return getMealsByLevelAndDietType(level, DietType.nonVegetarian);
  }

  // Helper to get meals by level and diet type
  static List<MealModel> getMealsByLevelAndDietType(FitnessLevel level, DietType dietType) {
    switch (level) {
      case FitnessLevel.beginner:
        switch (dietType) {
          case DietType.vegetarian:
            return getBeginnerVegetarianMeals();
          case DietType.vegan:
            return getBeginnerVeganMeals();
          case DietType.nonVegetarian:
            return getBeginnerMeals();
        }
      case FitnessLevel.intermediate:
        switch (dietType) {
          case DietType.vegetarian:
            return getIntermediateVegetarianMeals();
          case DietType.vegan:
            return getIntermediateVeganMeals();
          case DietType.nonVegetarian:
            return getIntermediateMeals();
        }
      case FitnessLevel.advanced:
        switch (dietType) {
          case DietType.vegetarian:
            return getAdvancedVegetarianMeals();
          case DietType.vegan:
            return getAdvancedVeganMeals();
          case DietType.nonVegetarian:
            return getAdvancedMeals();
        }
    }
  }

  // ==================== VEGETARIAN MEAL PLANS ====================
  
  static List<MealModel> getBeginnerVegetarianMeals() {
    return [
      MealModel(
        id: 'veg_beg_breakfast',
        name: 'Upma with Vegetables',
        calories: 300,
        protein: 9,
        carbs: 52,
        fats: 7,
        mealType: 'Breakfast',
        ingredients: ['Rava (semolina) - 60g', 'Mixed vegetables - 80g', 'Peanuts - 10g', 'Curry leaves', 'Mustard seeds'],
      ),
      MealModel(
        id: 'veg_beg_mid_morning',
        name: 'Fruit Chaat',
        calories: 150,
        protein: 3,
        carbs: 35,
        fats: 2,
        mealType: 'Snack',
        ingredients: ['Apple - 1', 'Banana - 1', 'Pomegranate - 50g', 'Chaat masala', 'Lemon juice'],
      ),
      MealModel(
        id: 'veg_beg_lunch',
        name: 'Paneer Sabzi with Roti',
        calories: 420,
        protein: 22,
        carbs: 58,
        fats: 12,
        mealType: 'Lunch',
        ingredients: ['Paneer - 100g', 'Whole wheat roti - 3', 'Onion-tomato gravy', 'Dal - 30g', 'Salad'],
      ),
      MealModel(
        id: 'veg_beg_evening',
        name: 'Roasted Makhana',
        calories: 180,
        protein: 8,
        carbs: 28,
        fats: 5,
        mealType: 'Snack',
        ingredients: ['Makhana (fox nuts) - 40g', 'Ghee - 1 tsp', 'Rock salt', 'Black pepper'],
      ),
      MealModel(
        id: 'veg_beg_dinner',
        name: 'Palak Paneer with Rice',
        calories: 400,
        protein: 20,
        carbs: 52,
        fats: 14,
        mealType: 'Dinner',
        ingredients: ['Paneer - 80g', 'Spinach - 150g', 'Rice - 80g', 'Roti - 2', 'Raita - 100g'],
      ),
    ];
  }

  static List<MealModel> getIntermediateVegetarianMeals() {
    return [
      MealModel(
        id: 'veg_int_breakfast',
        name: 'Moong Dal Cheela',
        calories: 450,
        protein: 24,
        carbs: 62,
        fats: 12,
        mealType: 'Breakfast',
        ingredients: ['Moong dal - 80g', 'Paneer - 50g', 'Onion - 1', 'Green chili - 2', 'Curd - 100g'],
      ),
      MealModel(
        id: 'veg_int_mid_morning',
        name: 'Paneer Smoothie',
        calories: 280,
        protein: 22,
        carbs: 28,
        fats: 8,
        mealType: 'Snack',
        ingredients: ['Paneer - 80g', 'Milk - 200ml', 'Banana - 1', 'Almonds - 10', 'Honey - 1 tsp'],
      ),
      MealModel(
        id: 'veg_int_lunch',
        name: 'Chole with Brown Rice',
        calories: 520,
        protein: 24,
        carbs: 80,
        fats: 12,
        mealType: 'Lunch',
        ingredients: ['Chickpeas - 120g', 'Brown rice - 120g', 'Roti - 2', 'Salad - 100g', 'Raita - 100g'],
      ),
      MealModel(
        id: 'veg_int_evening',
        name: 'Paneer Tikka',
        calories: 300,
        protein: 26,
        carbs: 18,
        fats: 14,
        mealType: 'Snack',
        ingredients: ['Paneer - 120g', 'Curd - 80g', 'Tandoori masala', 'Bell peppers - 50g', 'Onion - 1'],
      ),
      MealModel(
        id: 'veg_int_dinner',
        name: 'Mixed Dal with Vegetables',
        calories: 480,
        protein: 22,
        carbs: 68,
        fats: 12,
        mealType: 'Dinner',
        ingredients: ['Mixed dal - 80g', 'Rice - 100g', 'Mixed vegetables - 150g', 'Roti - 2', 'Ghee - 1 tsp'],
      ),
      MealModel(
        id: 'veg_int_night',
        name: 'Cottage Cheese Bowl',
        calories: 220,
        protein: 18,
        carbs: 12,
        fats: 10,
        mealType: 'Snack',
        ingredients: ['Paneer - 100g', 'Cucumber - 50g', 'Tomato - 1', 'Lemon juice', 'Chaat masala'],
      ),
    ];
  }

  static List<MealModel> getAdvancedVegetarianMeals() {
    return [
      MealModel(
        id: 'veg_adv_breakfast',
        name: 'Paneer Bhurji with Paratha',
        calories: 580,
        protein: 36,
        carbs: 64,
        fats: 20,
        mealType: 'Breakfast',
        ingredients: ['Paneer - 150g', 'Whole wheat paratha - 3', 'Onion - 1', 'Tomato - 2', 'Ghee - 2 tsp'],
      ),
      MealModel(
        id: 'veg_adv_mid_morning',
        name: 'Protein Shake with Nuts',
        calories: 420,
        protein: 32,
        carbs: 48,
        fats: 14,
        mealType: 'Snack',
        ingredients: ['Whey protein - 40g', 'Milk - 300ml', 'Almonds - 15', 'Dates - 3', 'Banana - 1', 'Peanut butter - 1 tbsp'],
      ),
      MealModel(
        id: 'veg_adv_lunch',
        name: 'Paneer Pulao with Raita',
        calories: 680,
        protein: 42,
        carbs: 88,
        fats: 18,
        mealType: 'Lunch',
        ingredients: ['Paneer - 150g', 'Basmati rice - 150g', 'Mixed vegetables - 100g', 'Raita - 150g', 'Salad - 100g'],
      ),
      MealModel(
        id: 'veg_adv_post_workout',
        name: 'Rajma with Brown Rice',
        calories: 480,
        protein: 24,
        carbs: 72,
        fats: 10,
        mealType: 'Snack',
        ingredients: ['Rajma - 120g', 'Brown rice - 100g', 'Onion - 1', 'Tomato gravy', 'Lemon'],
      ),
      MealModel(
        id: 'veg_adv_evening',
        name: 'Soya Chaap Tikka',
        calories: 350,
        protein: 28,
        carbs: 32,
        fats: 12,
        mealType: 'Snack',
        ingredients: ['Soya chaap - 150g', 'Curd - 100g', 'Tandoori masala', 'Bell peppers - 50g', 'Onion - 1'],
      ),
      MealModel(
        id: 'veg_adv_dinner',
        name: 'Dal Makhani with Roti',
        calories: 720,
        protein: 38,
        carbs: 92,
        fats: 22,
        mealType: 'Dinner',
        ingredients: ['Black dal - 100g', 'Whole wheat roti - 4', 'Paneer - 80g', 'Mixed vegetables - 100g', 'Salad'],
      ),
      MealModel(
        id: 'veg_adv_night',
        name: 'Casein Shake',
        calories: 280,
        protein: 32,
        carbs: 18,
        fats: 10,
        mealType: 'Snack',
        ingredients: ['Casein protein - 35g', 'Milk - 250ml', 'Almonds - 15g', 'Cardamom powder'],
      ),
    ];
  }

  // ==================== VEGAN MEAL PLANS ====================
  
  static List<MealModel> getBeginnerVeganMeals() {
    return [
      MealModel(
        id: 'vegan_beg_breakfast',
        name: 'Oats Porridge with Fruits',
        calories: 320,
        protein: 10,
        carbs: 58,
        fats: 7,
        mealType: 'Breakfast',
        ingredients: ['Oats - 60g', 'Almond milk - 200ml', 'Banana - 1', 'Dates - 3', 'Chia seeds - 1 tbsp'],
      ),
      MealModel(
        id: 'vegan_beg_mid_morning',
        name: 'Mixed Nuts',
        calories: 180,
        protein: 6,
        carbs: 18,
        fats: 12,
        mealType: 'Snack',
        ingredients: ['Almonds - 15g', 'Walnuts - 15g', 'Raisins - 20g', 'Dates - 2'],
      ),
      MealModel(
        id: 'vegan_beg_lunch',
        name: 'Chana Masala with Roti',
        calories: 450,
        protein: 20,
        carbs: 72,
        fats: 10,
        mealType: 'Lunch',
        ingredients: ['Chickpeas - 100g', 'Whole wheat roti - 3', 'Onion-tomato gravy', 'Salad - 100g'],
      ),
      MealModel(
        id: 'vegan_beg_evening',
        name: 'Roasted Chana',
        calories: 200,
        protein: 12,
        carbs: 32,
        fats: 4,
        mealType: 'Snack',
        ingredients: ['Roasted chana - 50g', 'Peanuts - 20g', 'Chaat masala'],
      ),
      MealModel(
        id: 'vegan_beg_dinner',
        name: 'Vegetable Khichdi',
        calories: 380,
        protein: 14,
        carbs: 68,
        fats: 8,
        mealType: 'Dinner',
        ingredients: ['Rice - 60g', 'Moong dal - 40g', 'Mixed vegetables - 150g', 'Turmeric', 'Cumin'],
      ),
    ];
  }

  static List<MealModel> getIntermediateVeganMeals() {
    return [
      MealModel(
        id: 'vegan_int_breakfast',
        name: 'Besan Cheela with Chutney',
        calories: 450,
        protein: 22,
        carbs: 62,
        fats: 12,
        mealType: 'Breakfast',
        ingredients: ['Besan (gram flour) - 80g', 'Onion - 1', 'Tomato - 1', 'Green chili - 2', 'Coconut chutney'],
      ),
      MealModel(
        id: 'vegan_int_mid_morning',
        name: 'Soy Protein Shake',
        calories: 280,
        protein: 26,
        carbs: 32,
        fats: 6,
        mealType: 'Snack',
        ingredients: ['Soy protein - 30g', 'Almond milk - 250ml', 'Banana - 1', 'Peanut butter - 1 tbsp'],
      ),
      MealModel(
        id: 'vegan_int_lunch',
        name: 'Soya Curry with Brown Rice',
        calories: 520,
        protein: 28,
        carbs: 74,
        fats: 12,
        mealType: 'Lunch',
        ingredients: ['Soya chunks - 80g', 'Brown rice - 120g', 'Roti - 2', 'Mixed vegetables - 100g', 'Salad'],
      ),
      MealModel(
        id: 'vegan_int_evening',
        name: 'Hummus with Vegetables',
        calories: 280,
        protein: 14,
        carbs: 36,
        fats: 10,
        mealType: 'Snack',
        ingredients: ['Chickpeas - 80g', 'Tahini - 1 tbsp', 'Carrot sticks - 50g', 'Cucumber - 50g', 'Lemon juice'],
      ),
      MealModel(
        id: 'vegan_int_dinner',
        name: 'Mixed Dal with Quinoa',
        calories: 480,
        protein: 24,
        carbs: 72,
        fats: 10,
        mealType: 'Dinner',
        ingredients: ['Mixed dal - 80g', 'Quinoa - 80g', 'Spinach - 100g', 'Roti - 2', 'Salad'],
      ),
      MealModel(
        id: 'vegan_int_night',
        name: 'Tofu Scramble',
        calories: 220,
        protein: 18,
        carbs: 14,
        fats: 12,
        mealType: 'Snack',
        ingredients: ['Tofu - 120g', 'Onion - 1', 'Tomato - 1', 'Turmeric', 'Black salt'],
      ),
    ];
  }

  static List<MealModel> getAdvancedVeganMeals() {
    return [
      MealModel(
        id: 'vegan_adv_breakfast',
        name: 'Tofu Bhurji with Paratha',
        calories: 580,
        protein: 32,
        carbs: 72,
        fats: 18,
        mealType: 'Breakfast',
        ingredients: ['Tofu - 200g', 'Whole wheat paratha - 3', 'Onion - 1', 'Tomato - 2', 'Coconut oil - 2 tsp'],
      ),
      MealModel(
        id: 'vegan_adv_mid_morning',
        name: 'Pea Protein Shake',
        calories: 420,
        protein: 35,
        carbs: 48,
        fats: 12,
        mealType: 'Snack',
        ingredients: ['Pea protein - 40g', 'Oat milk - 300ml', 'Almonds - 15', 'Dates - 3', 'Banana - 1', 'Almond butter - 1 tbsp'],
      ),
      MealModel(
        id: 'vegan_adv_lunch',
        name: 'Soya Biryani',
        calories: 680,
        protein: 38,
        carbs: 98,
        fats: 16,
        mealType: 'Lunch',
        ingredients: ['Soya chunks - 120g', 'Basmati rice - 150g', 'Mixed vegetables - 100g', 'Coconut raita - 100g', 'Salad'],
      ),
      MealModel(
        id: 'vegan_adv_post_workout',
        name: 'Black Chana with Rice',
        calories: 480,
        protein: 26,
        carbs: 76,
        fats: 8,
        mealType: 'Snack',
        ingredients: ['Black chickpeas - 120g', 'Brown rice - 100g', 'Onion - 1', 'Tomato gravy', 'Lemon'],
      ),
      MealModel(
        id: 'vegan_adv_evening',
        name: 'Soya Chaap Tikka',
        calories: 350,
        protein: 28,
        carbs: 32,
        fats: 12,
        mealType: 'Snack',
        ingredients: ['Soya chaap - 150g', 'Coconut yogurt - 80g', 'Tandoori masala', 'Bell peppers - 50g', 'Onion - 1'],
      ),
      MealModel(
        id: 'vegan_adv_dinner',
        name: 'Mushroom Curry with Roti',
        calories: 720,
        protein: 32,
        carbs: 102,
        fats: 22,
        mealType: 'Dinner',
        ingredients: ['Mushrooms - 200g', 'Whole wheat roti - 4', 'Tofu - 100g', 'Mixed vegetables - 100g', 'Salad'],
      ),
      MealModel(
        id: 'vegan_adv_night',
        name: 'Pea Protein Shake',
        calories: 280,
        protein: 32,
        carbs: 20,
        fats: 8,
        mealType: 'Snack',
        ingredients: ['Pea protein - 35g', 'Almond milk - 250ml', 'Walnuts - 15g', 'Cinnamon'],
      ),
    ];
  }
}
