import '../utils/constants.dart';
import 'exercise_model.dart';

class WorkoutModel {
  final String id;
  final String name;
  final int duration; // in minutes
  final FitnessLevel level;
  final MuscleGroup muscleGroup;
  final int dayOfWeek; // 1-7 (Monday-Sunday)
  final List<ExerciseModel> exercises;
  final String? imageUrl;
  final DateTime? createdAt;

  WorkoutModel({
    required this.id,
    required this.name,
    required this.duration,
    required this.level,
    required this.muscleGroup,
    required this.dayOfWeek,
    required this.exercises,
    this.imageUrl,
    this.createdAt,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'duration': duration,
      'level': level.name,
      'muscleGroup': muscleGroup.name,
      'dayOfWeek': dayOfWeek,
      'exercises': exercises.map((e) => e.toJson()).toList(),
      'imageUrl': imageUrl,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  // Create from JSON
  factory WorkoutModel.fromJson(Map<String, dynamic> json) {
    return WorkoutModel(
      id: json['id'] as String,
      name: json['name'] as String,
      duration: json['duration'] as int,
      level: FitnessLevel.values.firstWhere(
        (e) => e.name == json['level'],
        orElse: () => FitnessLevel.beginner,
      ),
      muscleGroup: MuscleGroup.values.firstWhere(
        (e) => e.name == json['muscleGroup'],
        orElse: () => MuscleGroup.fullBody,
      ),
      dayOfWeek: json['dayOfWeek'] as int,
      exercises: (json['exercises'] as List)
          .map((e) => ExerciseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      imageUrl: json['imageUrl'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
    );
  }

  // Get total exercises count
  int get totalExercises => exercises.length;

  // Get total sets
  int get totalSets => exercises.fold(0, (sum, exercise) => sum + exercise.sets);

  // Get formatted duration
  String get formattedDuration {
    if (duration < 60) {
      return '$duration min';
    }
    final hours = duration ~/ 60;
    final minutes = duration % 60;
    if (minutes == 0) {
      return '$hours hr';
    }
    return '$hours hr $minutes min';
  }

  // Get day name
  String get dayName {
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return days[dayOfWeek - 1];
  }

  // Calculate estimated calories burned (rough estimate)
  int get estimatedCaloriesBurned {
    // Basic calculation: duration * intensity factor
    double intensityFactor = 5.0; // Base factor
    
    switch (level) {
      case FitnessLevel.beginner:
        intensityFactor = 4.0;
        break;
      case FitnessLevel.intermediate:
        intensityFactor = 6.0;
        break;
      case FitnessLevel.advanced:
        intensityFactor = 8.0;
        break;
    }
    
    return (duration * intensityFactor).round();
  }

  // Get effective image URL based on muscle group if none provided
  String get effectiveImageUrl {
    if (imageUrl != null && imageUrl!.isNotEmpty) return imageUrl!;
    switch (muscleGroup) {
      case MuscleGroup.chest:
      case MuscleGroup.arms:
      case MuscleGroup.shoulders:
        return 'assets/images/workout_arms.jpg';
      case MuscleGroup.back:
      case MuscleGroup.core:
        return 'assets/images/workout_back.jpg';
      case MuscleGroup.legs:
      case MuscleGroup.fullBody:
        return 'assets/images/workout_legs.jpg';
    }
  }

  @override
  String toString() {
    return 'WorkoutModel(name: $name, duration: $duration min, exercises: $totalExercises)';
  }
}
