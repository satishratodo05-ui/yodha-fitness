import 'dart:convert';

class StepData {
  final DateTime date;
  final int steps;
  final int goal;

  StepData({
    required this.date,
    required this.steps,
    required this.goal,
  });

  Map<String, dynamic> toMap() {
    return {
      'date': date.toIso8601String(),
      'steps': steps,
      'goal': goal,
    };
  }

  factory StepData.fromMap(Map<String, dynamic> map) {
    return StepData(
      date: DateTime.parse(map['date']),
      steps: map['steps']?.toInt() ?? 0,
      goal: map['goal']?.toInt() ?? 10000,
    );
  }

  String toJson() => json.encode(toMap());

  factory StepData.fromJson(String source) => StepData.fromMap(json.decode(source));

  StepData copyWith({
    DateTime? date,
    int? steps,
    int? goal,
  }) {
    return StepData(
      date: date ?? this.date,
      steps: steps ?? this.steps,
      goal: goal ?? this.goal,
    );
  }
}
