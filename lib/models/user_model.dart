import '../utils/constants.dart';

class UserModel {
  final String id;
  final String name;
  final String mobile;
  final double weight; // in kg
  final int age;
  final double height; // in cm
  final FitnessLevel level;
  final DateTime createdAt;
  final DateTime? updatedAt;

  UserModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.weight,
    required this.age,
    required this.height,
    required this.level,
    required this.createdAt,
    this.updatedAt,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'weight': weight,
      'age': age,
      'height': height,
      'level': level.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  // Create from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      mobile: json['mobile'] as String,
      weight: (json['weight'] as num).toDouble(),
      age: json['age'] as int,
      height: (json['height'] as num).toDouble(),
      level: FitnessLevel.values.firstWhere(
        (e) => e.name == json['level'],
        orElse: () => FitnessLevel.beginner,
      ),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.tryParse(json['updatedAt'].toString()) 
          : null,
    );
  }

  // Create a copy with updated fields
  UserModel copyWith({
    String? id,
    String? name,
    String? mobile,
    double? weight,
    int? age,
    double? height,
    FitnessLevel? level,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      mobile: mobile ?? this.mobile,
      weight: weight ?? this.weight,
      age: age ?? this.age,
      height: height ?? this.height,
      level: level ?? this.level,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Calculate BMI
  double get bmi {
    final heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  // Get BMI category
  String get bmiCategory {
    final bmiValue = bmi;
    if (bmiValue < 18.5) return 'Underweight';
    if (bmiValue < 25) return 'Normal';
    if (bmiValue < 30) return 'Overweight';
    return 'Obese';
  }

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, level: ${level.name})';
  }
}
