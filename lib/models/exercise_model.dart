class ExerciseModel {
  final String id;
  final String name;
  final int sets;
  final int reps;
  final int restSeconds;
  final List<String> instructions;
  final String difficulty;
  final String? videoUrl;
  final String? imageUrl;

  ExerciseModel({
    required this.id,
    required this.name,
    required this.sets,
    required this.reps,
    required this.restSeconds,
    required this.instructions,
    required this.difficulty,
    this.videoUrl,
    this.imageUrl,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'sets': sets,
      'reps': reps,
      'restSeconds': restSeconds,
      'instructions': instructions,
      'difficulty': difficulty,
      'videoUrl': videoUrl,
      'imageUrl': imageUrl,
    };
  }

  // Create from JSON
  factory ExerciseModel.fromJson(Map<String, dynamic> json) {
    return ExerciseModel(
      id: json['id'] as String,
      name: json['name'] as String,
      sets: json['sets'] as int,
      reps: json['reps'] as int,
      restSeconds: json['restSeconds'] as int,
      instructions: List<String>.from(json['instructions'] as List),
      difficulty: json['difficulty'] as String,
      videoUrl: json['videoUrl'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  // Get formatted rest time
  String get formattedRestTime {
    if (restSeconds < 60) {
      return '$restSeconds sec';
    }
    final minutes = restSeconds ~/ 60;
    final seconds = restSeconds % 60;
    if (seconds == 0) {
      return '$minutes min';
    }
    return '$minutes min $seconds sec';
  }

  // Get exercise summary
  String get summary {
    return '$sets sets × $reps reps';
  }

  @override
  String toString() {
    return 'ExerciseModel(name: $name, sets: $sets, reps: $reps)';
  }
}
