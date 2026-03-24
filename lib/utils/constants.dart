import 'package:flutter/material.dart';

// App Colors
class AppColors {
  // 🔥 Dark Theme Red and Black Palette
  static const Color primary = Color(0xFFE50914);       // Premium Red
  static const Color primaryLight = Color(0xFFFF4B4B);  // Light Red
  static const Color secondary = Color(0xFFB81D24);     // Deep Red
  static const Color success = Color(0xFF00C896);       // Fresh Mint Green
  static const Color warning = Color(0xFFFFB830);       // Warm Gold
  static const Color error = Color(0xFFE50914);         // Premium Red

  // ✨ Premium Dark Background Palette
  static const Color background = Color(0xFF000000);   // Deep Black
  static const Color surface = Color(0xFF141414);       // Dark gray surface
  static const Color surfaceVariant = Color(0xFF2B2B2B); // Lighter dark variant
  static const Color cardBackground = Color(0xFF141414); // Dark cards
  static const Color textPrimary = Color(0xFFFFFFFF);   // Pure White
  static const Color textSecondary = Color(0xFFB3B3B3); // Light Gray
  static const Color textHint = Color(0xFF808080);      // Medium Gray
  static const Color divider = Color(0xFF333333);       // Dark gray divider
}

// Text Styles - High Contrast
class AppTextStyles {
  static const String fontFamily = 'Outfit'; 

  static const TextStyle headline1 = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle headline2 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle headline3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.5,
  );
}

// Shadows - Deep Premium Feel
class AppShadows {
  static List<BoxShadow> soft = [
    BoxShadow(
      color: const Color(0xFF000000).withOpacity(0.5), 
      blurRadius: 10,
      offset: const Offset(0, 4),
      spreadRadius: 0,
    ),
  ];

  static List<BoxShadow> medium = [
    BoxShadow(
      color: const Color(0xFF000000).withOpacity(0.7), 
      blurRadius: 20,
      offset: const Offset(0, 8),
      spreadRadius: 2,
    ),
  ];

  static List<BoxShadow> premium = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.3), 
      blurRadius: 24,
      offset: const Offset(0, 8),
      spreadRadius: -2,
    ),
  ];
}

// Spacing
class AppSpacing {
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 24.0;
  static const double lg = 32.0;
  static const double xl = 48.0;
  static const double xxl = 64.0;
  static const double xxxl = 80.0;
}

// Border Radius - Radical Curves
class AppRadius {
  static const double xs = 8.0;
  static const double sm = 16.0;
  static const double md = 24.0;
  static const double lg = 32.0;
  static const double xl = 48.0;
  static final BorderRadius roundedMd = BorderRadius.circular(md);
  static final BorderRadius roundedLg = BorderRadius.circular(lg);
}

// Firestore Collections
class FirestoreCollections {
  static const String users = 'users';
  static const String workouts = 'workouts';
  static const String userProgress = 'userProgress';
  static const String dailyProgress = 'dailyProgress';
  static const String nutrition = 'nutrition';
}

// Fitness Levels
enum FitnessLevel {
  beginner,
  intermediate,
  advanced,
}

extension FitnessLevelExtension on FitnessLevel {
  String get name {
    switch (this) {
      case FitnessLevel.beginner:
        return 'Beginner';
      case FitnessLevel.intermediate:
        return 'Intermediate';
      case FitnessLevel.advanced:
        return 'Advanced';
    }
  }

  String get description {
    switch (this) {
      case FitnessLevel.beginner:
        return '20-25 min workouts • Perfect for starting your fitness journey';
      case FitnessLevel.intermediate:
        return '30-40 min workouts • Build strength with muscle splits';
      case FitnessLevel.advanced:
        return '45-60 min workouts • Push your limits with PPL programs';
    }
  }

  Color get color {
    switch (this) {
      case FitnessLevel.beginner:
        return AppColors.primaryLight;
      case FitnessLevel.intermediate:
        return AppColors.secondary;
      case FitnessLevel.advanced:
        return AppColors.primary;
    }
  }
}

// Diet Modes
enum DietMode {
  bulk,
  cut,
  maintenance,
}

extension DietModeExtension on DietMode {
  String get name {
    switch (this) {
      case DietMode.bulk:
        return 'Bulk';
      case DietMode.cut:
        return 'Cut';
      case DietMode.maintenance:
        return 'Maintenance';
    }
  }
}

// Diet Types
enum DietType {
  vegetarian,
  nonVegetarian,
  vegan,
}

extension DietTypeExtension on DietType {
  String get name {
    switch (this) {
      case DietType.vegetarian:
        return 'Vegetarian';
      case DietType.nonVegetarian:
        return 'Non-Vegetarian';
      case DietType.vegan:
        return 'Vegan';
    }
  }

  IconData get icon {
    switch (this) {
      case DietType.vegetarian:
        return Icons.eco_rounded;
      case DietType.nonVegetarian:
        return Icons.restaurant_rounded;
      case DietType.vegan:
        return Icons.spa_rounded;
    }
  }

  Color get color {
    switch (this) {
      case DietType.vegetarian:
        return AppColors.success;
      case DietType.nonVegetarian:
        return AppColors.primary;
      case DietType.vegan:
        return AppColors.primaryLight;
    }
  }
}

// Muscle Groups
enum MuscleGroup {
  chest,
  back,
  legs,
  arms,
  shoulders,
  core,
  fullBody,
}

extension MuscleGroupExtension on MuscleGroup {
  String get name {
    switch (this) {
      case MuscleGroup.chest:
        return 'Chest';
      case MuscleGroup.back:
        return 'Back';
      case MuscleGroup.legs:
        return 'Legs';
      case MuscleGroup.arms:
        return 'Arms';
      case MuscleGroup.shoulders:
        return 'Shoulders';
      case MuscleGroup.core:
        return 'Core';
      case MuscleGroup.fullBody:
        return 'Full Body';
    }
  }
}
