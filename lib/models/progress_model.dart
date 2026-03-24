class ProgressModel {
  final String id;
  final String userId;
  final DateTime date;
  final double? weight; // in kg
  final int? caloriesConsumed;
  final int? caloriesBurned;
  final int? waterIntake; // in ml
  final int? steps;
  final bool workoutCompleted;
  final String? notes;
  
  // Advanced tracking (for advanced users)
  final double? benchPressPR; // in kg
  final double? squatPR; // in kg
  final double? deadliftPR; // in kg
  
  // Body measurements (for intermediate/advanced)
  final double? chest; // in cm
  final double? waist; // in cm
  final double? arms; // in cm
  final double? legs; // in cm

  ProgressModel({
    required this.id,
    required this.userId,
    required this.date,
    this.weight,
    this.caloriesConsumed,
    this.caloriesBurned,
    this.waterIntake,
    this.steps,
    this.workoutCompleted = false,
    this.notes,
    this.benchPressPR,
    this.squatPR,
    this.deadliftPR,
    this.chest,
    this.waist,
    this.arms,
    this.legs,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'weight': weight,
      'caloriesConsumed': caloriesConsumed,
      'caloriesBurned': caloriesBurned,
      'waterIntake': waterIntake,
      'steps': steps,
      'workoutCompleted': workoutCompleted,
      'notes': notes,
      'benchPressPR': benchPressPR,
      'squatPR': squatPR,
      'deadliftPR': deadliftPR,
      'chest': chest,
      'waist': waist,
      'arms': arms,
      'legs': legs,
    };
  }

  // Create from JSON
  factory ProgressModel.fromJson(Map<String, dynamic> json) {
    return ProgressModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      date: DateTime.tryParse(json['date']?.toString() ?? '') ?? DateTime.now(),
      weight: json['weight'] != null ? (json['weight'] as num).toDouble() : null,
      caloriesConsumed: json['caloriesConsumed'] as int?,
      caloriesBurned: json['caloriesBurned'] as int?,
      waterIntake: json['waterIntake'] as int?,
      steps: json['steps'] as int?,
      workoutCompleted: json['workoutCompleted'] as bool? ?? false,
      notes: json['notes'] as String?,
      benchPressPR: json['benchPressPR'] != null ? (json['benchPressPR'] as num).toDouble() : null,
      squatPR: json['squatPR'] != null ? (json['squatPR'] as num).toDouble() : null,
      deadliftPR: json['deadliftPR'] != null ? (json['deadliftPR'] as num).toDouble() : null,
      chest: json['chest'] != null ? (json['chest'] as num).toDouble() : null,
      waist: json['waist'] != null ? (json['waist'] as num).toDouble() : null,
      arms: json['arms'] != null ? (json['arms'] as num).toDouble() : null,
      legs: json['legs'] != null ? (json['legs'] as num).toDouble() : null,
    );
  }

  // Get net calories (consumed - burned)
  int? get netCalories {
    if (caloriesConsumed == null || caloriesBurned == null) return null;
    return caloriesConsumed! - caloriesBurned!;
  }

  // Check if water goal met (assuming 2000ml goal)
  bool get waterGoalMet {
    return waterIntake != null && waterIntake! >= 2000;
  }

  // Check if step goal met (assuming 10000 steps goal)
  bool get stepGoalMet {
    return steps != null && steps! >= 10000;
  }

  // Get formatted date
  String get formattedDate {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Create a copy with updated fields
  ProgressModel copyWith({
    String? id,
    String? userId,
    DateTime? date,
    double? weight,
    int? caloriesConsumed,
    int? caloriesBurned,
    int? waterIntake,
    int? steps,
    bool? workoutCompleted,
    String? notes,
    double? benchPressPR,
    double? squatPR,
    double? deadliftPR,
    double? chest,
    double? waist,
    double? arms,
    double? legs,
  }) {
    return ProgressModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      weight: weight ?? this.weight,
      caloriesConsumed: caloriesConsumed ?? this.caloriesConsumed,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      waterIntake: waterIntake ?? this.waterIntake,
      steps: steps ?? this.steps,
      workoutCompleted: workoutCompleted ?? this.workoutCompleted,
      notes: notes ?? this.notes,
      benchPressPR: benchPressPR ?? this.benchPressPR,
      squatPR: squatPR ?? this.squatPR,
      deadliftPR: deadliftPR ?? this.deadliftPR,
      chest: chest ?? this.chest,
      waist: waist ?? this.waist,
      arms: arms ?? this.arms,
      legs: legs ?? this.legs,
    );
  }

  @override
  String toString() {
    return 'ProgressModel(date: $formattedDate, weight: $weight, workoutCompleted: $workoutCompleted)';
  }
}
