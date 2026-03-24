import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../providers/workout_provider.dart';
import '../../providers/nutrition_provider.dart';
import '../../providers/progress_provider.dart';
import '../../services/notification_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/level_card.dart';
import '../../utils/constants.dart';
import '../home/home_screen.dart';
import 'package:animate_do/animate_do.dart';

class LevelSelectionScreen extends StatefulWidget {
  final String name;
  final String mobile;
  final double weight;
  final int age;
  final double height;

  const LevelSelectionScreen({
    super.key,
    required this.name,
    required this.mobile,
    required this.weight,
    required this.age,
    required this.height,
  });

  @override
  State<LevelSelectionScreen> createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  FitnessLevel? _selectedLevel;

  Future<void> _handleContinue() async {
    if (_selectedLevel == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a fitness level'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final userProvider = context.read<UserProvider>();
    final workoutProvider = context.read<WorkoutProvider>();
    final nutritionProvider = context.read<NutritionProvider>();
    final progressProvider = context.read<ProgressProvider>();

    // Create user profile
    final success = await userProvider.createProfile(
      name: widget.name,
      mobile: widget.mobile,
      weight: widget.weight,
      age: widget.age,
      height: widget.height,
      level: _selectedLevel!,
    );

    if (success && mounted) {
      // Initialize providers with user level
      await workoutProvider.initializeWorkouts(_selectedLevel!);
      await nutritionProvider.initializeNutrition(_selectedLevel!);
      await progressProvider.initializeProgress();

      // Schedule notifications
      await NotificationService().initialize();
      await NotificationService().scheduleDefaultReminders();

      // Navigate to home screen (remove all previous routes)
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const HomeScreen(),
          ),
          (route) => false,
        );
      }
    } else if (mounted && userProvider.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(userProvider.error!),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('EXPERIENCE LEVEL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2)),
      ),
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Opacity(
              opacity: 0.4,
              child: Image.asset(
                'assets/images/hero_bg.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.8),
                    AppColors.background.withOpacity(0.95),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    
                    // Icon
                    Center(
                      child: FadeInDown(
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                          ),
                          child: const Icon(
                            Icons.bolt_rounded,
                            size: 60,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: AppSpacing.xl),
                    
                    // Title
                    FadeInUp(
                      child: Text(
                        'PICK YOUR LEVEL',
                        style: AppTextStyles.headline1.copyWith(fontSize: 28, letterSpacing: -1),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    FadeInUp(
                      delay: const Duration(milliseconds: 100),
                      child: Text(
                        'Choose where you want to start. You can always change this later.',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: AppSpacing.xxl),
                    
                    // Level cards
                    FadeInUp(
                      delay: const Duration(milliseconds: 200),
                      child: LevelCard(
                        level: FitnessLevel.beginner,
                        isSelected: _selectedLevel == FitnessLevel.beginner,
                        onTap: () {
                          setState(() {
                            _selectedLevel = FitnessLevel.beginner;
                          });
                        },
                      ),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    FadeInUp(
                      delay: const Duration(milliseconds: 300),
                      child: LevelCard(
                        level: FitnessLevel.intermediate,
                        isSelected: _selectedLevel == FitnessLevel.intermediate,
                        onTap: () {
                          setState(() {
                            _selectedLevel = FitnessLevel.intermediate;
                          });
                        },
                      ),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    FadeInUp(
                      delay: const Duration(milliseconds: 400),
                      child: LevelCard(
                        level: FitnessLevel.advanced,
                        isSelected: _selectedLevel == FitnessLevel.advanced,
                        onTap: () {
                          setState(() {
                            _selectedLevel = FitnessLevel.advanced;
                          });
                        },
                      ),
                    ),
                    
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
            
            // Bottom button
            FadeInUp(
              delay: const Duration(milliseconds: 500),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.8),
                      blurRadius: 30,
                      offset: const Offset(0, -10),
                    ),
                  ],
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Consumer<UserProvider>(
                      builder: (context, userProvider, child) {
                        return CustomButton(
                          text: 'Start Your Journey',
                          onPressed: _handleContinue,
                          isLoading: userProvider.isLoading,
                          icon: Icons.rocket_launch_rounded,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildProgressDot(true),
                        const SizedBox(width: AppSpacing.sm),
                        _buildProgressDot(true),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Step 2 of 2',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ],
    ),
    );
  }

  Widget _buildProgressDot(bool isActive) {
    return Container(
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.divider,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
