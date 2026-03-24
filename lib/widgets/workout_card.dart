import 'package:flutter/material.dart';
import '../models/workout_model.dart';
import '../utils/constants.dart';

class WorkoutCard extends StatelessWidget {
  final WorkoutModel workout;
  final bool isCompleted;
  final VoidCallback onTap;

  const WorkoutCard({
    super.key,
    required this.workout,
    this.isCompleted = false,
    required this.onTap,
  });

  // Returns gradient colors based on level/muscle group for variety
  List<Color> get _gradientColors {
    switch (workout.muscleGroup) {
      case MuscleGroup.chest:
        return [const Color(0xFF6C47FF), const Color(0xFF9B80FF)];
      case MuscleGroup.back:
        return [const Color(0xFF0EA5E9), const Color(0xFF38BDF8)];
      case MuscleGroup.legs:
        return [const Color(0xFF10B981), const Color(0xFF34D399)];
      case MuscleGroup.arms:
        return [const Color(0xFFFF6B6B), const Color(0xFFFF9A9A)];
      case MuscleGroup.shoulders:
        return [const Color(0xFFFFB830), const Color(0xFFFFCF73)];
      case MuscleGroup.core:
        return [const Color(0xFF8B5CF6), const Color(0xFFA78BFA)];
      case MuscleGroup.fullBody:
        return [const Color(0xFF6C47FF), const Color(0xFFFF6B6B)];
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = _gradientColors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: colors[0].withAlpha(30),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Stack(
            children: [
              // Decorative gradient accent on the left
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 6,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(
                    left: 24, right: 20, top: 24, bottom: 24),
                child: Row(
                  children: [
                    // Icon with gradient background
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: colors,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: colors[0].withAlpha(80),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        _getMuscleGroupIcon(workout.muscleGroup),
                        color: Colors.white,
                        size: 32,
                      ),
                    ),

                    const SizedBox(width: 20),

                    // Workout info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            workout.name,
                            style: const TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                              letterSpacing: -0.3,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              _infoPill(
                                  Icons.timer_rounded, '${workout.duration} min'),
                              const SizedBox(width: 8),
                              _infoPill(Icons.bolt_rounded,
                                  '${workout.totalExercises} drills'),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _coloredTag(
                                  workout.level.name, colors[0]),
                              const SizedBox(width: 6),
                              _coloredTag(
                                  workout.muscleGroup.name,
                                  AppColors.textSecondary),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Arrow or check
                    if (isCompleted)
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.success.withAlpha(30),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check_rounded,
                            color: AppColors.success, size: 20),
                      )
                    else
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: colors[0].withAlpha(20),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(Icons.arrow_forward_ios_rounded,
                            color: colors[0], size: 16),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoPill(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 13, color: AppColors.textHint),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _coloredTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppTextStyles.fontFamily,
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  IconData _getMuscleGroupIcon(MuscleGroup group) {
    switch (group) {
      case MuscleGroup.chest:
        return Icons.fitness_center;
      case MuscleGroup.back:
        return Icons.accessibility_new;
      case MuscleGroup.legs:
        return Icons.directions_run;
      case MuscleGroup.arms:
        return Icons.sports_martial_arts;
      case MuscleGroup.shoulders:
        return Icons.sports_gymnastics;
      case MuscleGroup.core:
        return Icons.self_improvement;
      case MuscleGroup.fullBody:
        return Icons.accessibility;
    }
  }
}
