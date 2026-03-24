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
      backgroundColor: AppColors.background,
      extendBody: true,
      body: screens[_currentIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppColors.primary.withOpacity(0.15), width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 40,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.8),
              blurRadius: 20,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              indicatorColor: AppColors.primary.withOpacity(0.12),
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primary,
                    letterSpacing: 0.5,
                  );
                }
                return TextStyle(
                  fontFamily: AppTextStyles.fontFamily,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textHint.withOpacity(0.6),
                );
              }),
            ),
            child: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: _updateIndex,
              backgroundColor: Colors.black,
              surfaceTintColor: Colors.transparent,
              height: 70,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.fitness_center_rounded, color: Color(0xFF404040)),
                  selectedIcon: Icon(Icons.fitness_center_rounded, color: AppColors.primary, size: 28),
                  label: 'WORKOUTS',
                ),
                NavigationDestination(
                  icon: Icon(Icons.restaurant_menu_rounded, color: Color(0xFF404040)),
                  selectedIcon: Icon(Icons.restaurant_menu_rounded, color: AppColors.primary, size: 28),
                  label: 'EATS',
                ),
                NavigationDestination(
                  icon: Icon(Icons.show_chart_rounded, color: Color(0xFF404040)),
                  selectedIcon: Icon(Icons.show_chart_rounded, color: AppColors.primary, size: 28),
                  label: 'PROGRESS',
                ),
                NavigationDestination(
                  icon: Icon(Icons.directions_walk_rounded, color: Color(0xFF404040)),
                  selectedIcon: Icon(Icons.directions_walk_rounded, color: AppColors.primary, size: 28),
                  label: 'STEPS',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_rounded, color: Color(0xFF404040)),
                  selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary, size: 28),
                  label: 'PROFILE',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
