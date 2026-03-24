import 'package:flutter/material.dart';

import 'package:yodha_fitness/utils/constants.dart';
import 'package:yodha_fitness/modules/progress/progress_screen.dart';
import 'package:yodha_fitness/modules/nutrition/nutrition_screen.dart';
import 'package:yodha_fitness/modules/settings/settings_screen.dart';
import 'package:yodha_fitness/modules/home/workouts_list_screen.dart';
import 'package:yodha_fitness/modules/steps/steps_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  void _updateIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const WorkoutsListScreen(),
      const NutritionScreen(),
      const ProgressScreen(),
      const StepsScreen(),
      const SettingsScreen(),
    ];
    
    return Scaffold(
      extendBody: true,
      body: screens[_currentIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6C47FF).withAlpha(30),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              indicatorColor: AppColors.primary.withAlpha(30),
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  );
                }
                return const TextStyle(
                  fontFamily: AppTextStyles.fontFamily,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textHint,
                );
              }),
            ),
            child: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: _updateIndex,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              height: 70,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.fitness_center_outlined, color: AppColors.textHint),
                  selectedIcon: Icon(Icons.fitness_center, color: AppColors.primary),
                  label: 'Workouts',
                ),
                NavigationDestination(
                  icon: Icon(Icons.restaurant_menu_outlined, color: AppColors.textHint),
                  selectedIcon: Icon(Icons.restaurant_menu, color: AppColors.primary),
                  label: 'Nutrition',
                ),
                NavigationDestination(
                  icon: Icon(Icons.show_chart_outlined, color: AppColors.textHint),
                  selectedIcon: Icon(Icons.show_chart, color: AppColors.primary),
                  label: 'Progress',
                ),
                NavigationDestination(
                  icon: Icon(Icons.directions_walk_outlined, color: AppColors.textHint),
                  selectedIcon: Icon(Icons.directions_walk, color: AppColors.primary),
                  label: 'Steps',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline, color: AppColors.textHint),
                  selectedIcon: Icon(Icons.person, color: AppColors.primary),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



// Placeholder for WorkoutDetailScreen (will be created next)
class WorkoutDetailScreen extends StatelessWidget {
  final dynamic workout;

  const WorkoutDetailScreen({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(workout.name, style: AppTextStyles.headline3),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Workout Header
            Row(
              children: [
                Icon(Icons.timer_outlined, size: 20, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text('${workout.duration} min', style: AppTextStyles.body.copyWith(color: AppColors.textSecondary)),
                const SizedBox(width: 16),
                Icon(Icons.fitness_center_outlined, size: 20, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text('${workout.exercises.length} Exercises', style: AppTextStyles.body.copyWith(color: AppColors.textSecondary)),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            
            // Exercises List
            ...workout.exercises.map<Widget>((exercise) => _buildExerciseCard(exercise)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseCard(dynamic exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (exercise.imageUrl != null)
            Image.network(
              exercise.imageUrl!,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: AppColors.surfaceVariant,
                child: const Icon(Icons.broken_image_outlined, size: 40, color: AppColors.textHint),
              ),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 200,
                  color: AppColors.surfaceVariant,
                  child: Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        exercise.name,
                        style: AppTextStyles.headline3.copyWith(fontSize: 18),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        exercise.difficulty ?? 'General',
                        style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _badge(Icons.repeat_rounded, '${exercise.sets} Sets'),
                    const SizedBox(width: 12),
                    _badge(Icons.refresh_rounded, '${exercise.reps} Reps'),
                    const SizedBox(width: 12),
                    _badge(Icons.timer_outlined, '${exercise.restSeconds}s Rest'),
                  ],
                ),
                if (exercise.instructions != null && exercise.instructions.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 8),
                  Text('Instructions:', style: AppTextStyles.bodyBold.copyWith(fontSize: 14)),
                  const SizedBox(height: 4),
                  ...exercise.instructions.map<Widget>((instruction) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• ', style: AppTextStyles.body),
                        Expanded(child: Text(instruction, style: AppTextStyles.body.copyWith(fontSize: 14, color: AppColors.textSecondary))),
                      ],
                    ),
                  )).toList(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(text, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
      ],
    );
  }
}
