import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/workout_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/workout_card.dart';
import '../../widgets/loading_widget.dart';
import '../../utils/constants.dart';
import '../../models/workout_model.dart';

import '../../utils/responsive_helper.dart';
import '../../models/exercise_model.dart';
import 'package:animate_do/animate_do.dart';

class WorkoutsListScreen extends StatefulWidget {
  const WorkoutsListScreen({super.key});

  @override
  State<WorkoutsListScreen> createState() => _WorkoutsListScreenState();
}

class _WorkoutsListScreenState extends State<WorkoutsListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<UserProvider>().user;
      if (user != null) {
        context.read<WorkoutProvider>().initializeWorkouts(user.level);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final workoutProvider = context.watch<WorkoutProvider>();
    final userProvider = context.watch<UserProvider>();

    final String greeting = _getGreeting();
    final userName = userProvider.user?.name.split(' ').first ?? 'Athlete';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: workoutProvider.isLoading
          ? const LoadingWidget(message: 'Curating your plan...')
          : workoutProvider.workouts.isEmpty
              ? _buildEmptyState()
              : CustomScrollView(
                  slivers: [
                    // ── Hero Header ──
                    SliverToBoxAdapter(
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.only(
                            left: 32, right: 32, top: 70, bottom: 40),
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage('assets/images/hero_bg.png'),
                            fit: BoxFit.cover,
                            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
                          ),
                          gradient: const LinearGradient(
                            colors: [Color(0xAAE50914), Color(0xAA8A0000), Color(0xAA1A1A1A)],
                            stops: [0.0, 0.5, 1.0],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(48),
                            bottomRight: Radius.circular(48),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFE50914).withOpacity((100/255.0)),
                              blurRadius: 32,
                              offset: const Offset(0, 16),
                            ),
                          ],
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Main Decorative circle
                            Positioned(
                              right: -40,
                              top: -40,
                              child: Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity((20/255.0)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white.withOpacity((10/255.0)),
                                      blurRadius: 40,
                                      spreadRadius: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Small decorative circle
                            Positioned(
                              left: 100,
                              bottom: -20,
                              child: Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity((15/255.0)),
                                ),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // User level badge
                                if (userProvider.user != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity((40/255.0)),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                          color: Colors.white.withOpacity((60/255.0)),
                                          width: 1),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity((10/255.0)),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.flash_on_rounded,
                                            color: Colors.white, size: 16),
                                        const SizedBox(width: 6),
                                        Text(
                                          userProvider.user!.level.name
                                              .toUpperCase(),
                                          style: const TextStyle(
                                            fontFamily: AppTextStyles.fontFamily,
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 2.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                const SizedBox(height: 24),
                                Text(
                                  '$greeting,',
                                  style: TextStyle(
                                    fontFamily: AppTextStyles.fontFamily,
                                    color: Colors.white.withOpacity((200/255.0)),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  userName,
                                  style: const TextStyle(
                                    fontFamily: AppTextStyles.fontFamily,
                                    color: Colors.white,
                                    fontSize: 38,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -1.0,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity((50/255.0)),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.local_fire_department_rounded, color: Color(0xFFFFB830), size: 20),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Ready to crush today\'s workout?',
                                        style: TextStyle(
                                          fontFamily: AppTextStyles.fontFamily,
                                          color: Colors.white.withOpacity((230/255.0)),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── Section Title ──
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                        child: Row(
                          children: [
                            Container(
                              width: 4,
                              height: 22,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFE50914), Color(0xFFB81D24)],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Your Programs',
                              style: TextStyle(
                                fontFamily: AppTextStyles.fontFamily,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceVariant,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Text(
                                '${workoutProvider.workouts.length} plans',
                                style: const TextStyle(
                                  fontFamily: AppTextStyles.fontFamily,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── Workout Grid ──
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final workout = workoutProvider.workouts[index];
                            return FadeInUp(
                              delay: Duration(milliseconds: 100 * index),
                              child: WorkoutCard(
                                workout: workout,
                                isCompleted: false,
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        WorkoutDetailScreen(workout: workout),
                                  ),
                                ),
                              ),
                            );
                          },
                          childCount: workoutProvider.workouts.length,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 600,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          mainAxisExtent: 130,
                        ),
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 32)),
                  ],
                ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }


  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.fitness_center_rounded,
                size: 56, color: AppColors.textHint),
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text('No Workouts Found', style: AppTextStyles.headline3),
          const SizedBox(height: AppSpacing.sm),
          const Text('Try refreshing or updating your level',
              style: AppTextStyles.body),
        ],
      ),
    );
  }
}

class WorkoutDetailScreen extends StatefulWidget {
  final WorkoutModel workout;

  const WorkoutDetailScreen({super.key, required this.workout});

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Premium Hero AppBar
              SliverAppBar(
                expandedHeight: 250,
                pinned: true,
                stretch: true,
                backgroundColor: AppColors.background,
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: const [StretchMode.zoomBackground],
                  title: Text(
                    widget.workout.name,
                    style: AppTextStyles.headline1.copyWith(
                      color: Colors.white,
                      fontSize: 22,
                      shadows: [Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 10)],
                    ),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        widget.workout.effectiveImageUrl,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                            colors: [
                              widget.workout.level.color.withOpacity(0.3),
                              AppColors.background.withOpacity(0.9),
                            ],
                          ),
                        ),
                      ),
                      // Pattern overlay
                      Positioned(
                        right: -50,
                        top: 20,
                        child: Icon(
                          Icons.fitness_center_rounded,
                          size: 200,
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      // Dark gradient for text readability
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                leading: IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Responsive(
                    mobile: _buildVerticalContent(),
                    desktop: _buildHorizontalContent(),
                  ),
                ),
              ),
              
              // Bottom padding for the sticky button
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),

          // Sticky Start Button at Bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, -5))],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SafeArea(
                child: ElevatedButton(
                  onPressed: () async {
                    await context.read<WorkoutProvider>().markWorkoutComplete(DateTime.now(), true);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Awesome! Workout logged successfully! 🏆'), backgroundColor: AppColors.success));
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.workout.level.color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                    elevation: 0,
                  ),
                  child: Text('COMPLETE WORKOUT', style: AppTextStyles.button.copyWith(color: Colors.white, letterSpacing: 1.5, fontSize: 16)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInUp(child: _buildPremiumQuickStats()),
        const SizedBox(height: AppSpacing.xxl),
        FadeInUp(
          delay: const Duration(milliseconds: 100),
          child: _buildExerciseSectionTitle(),
        ),
        const SizedBox(height: AppSpacing.md),
        _buildExerciseList(),
      ],
    );
  }

  Widget _buildHorizontalContent() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: FadeInUp(child: _buildPremiumQuickStats()),
        ),
        const SizedBox(width: AppSpacing.xxl),
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: _buildExerciseSectionTitle(),
              ),
              const SizedBox(height: AppSpacing.md),
              _buildExerciseList(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExerciseSectionTitle() {
    return Row(
      children: [
        const Icon(Icons.list_alt_rounded, color: AppColors.textPrimary),
        const SizedBox(width: 8),
        Text('TRAINING PROTOCOL', style: AppTextStyles.headline3.copyWith(letterSpacing: 2, fontSize: 16)),
      ],
    );
  }

  Widget _buildPremiumQuickStats() {
    return Theme(
      data: ThemeData().copyWith(dividerColor: Colors.transparent),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: AppShadows.premium,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statItem(Icons.timer_outlined, '${widget.workout.duration}', 'MIN'),
                  Container(height: 40, width: 1, color: AppColors.divider.withOpacity(0.1)),
                  _statItem(Icons.local_fire_department_rounded, '${widget.workout.estimatedCaloriesBurned}', 'KCAL', color: AppColors.error),
                  Container(height: 40, width: 1, color: AppColors.divider.withOpacity(0.1)),
                  _statItem(Icons.fitness_center_rounded, '${widget.workout.totalExercises}', 'DRILLS', color: AppColors.primary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(IconData icon, String value, String label, {Color color = AppColors.textPrimary}) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 12),
        Text(value, style: AppTextStyles.headline1.copyWith(fontSize: 24, color: color)),
        Text(label, style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
      ],
    );
  }

  Widget _buildExerciseList() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: widget.workout.exercises.length,
      itemBuilder: (context, index) {
        return FadeInUp(
          delay: Duration(milliseconds: 200 + (index * 100)),
          child: _exerciseCard(index + 1, widget.workout.exercises[index]),
        );
      },
    );
  }

  Widget _exerciseCard(int index, ExerciseModel exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.soft,
      ),
      child: Theme(
        data: ThemeData(dividerColor: Colors.transparent, splashColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          leading: Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
              shape: BoxShape.circle,
            ),
            child: Center(child: Text('$index', style: AppTextStyles.headline3.copyWith(color: Colors.white))),
          ),
          title: Text(exercise.name.toUpperCase(), style: AppTextStyles.bodyBold.copyWith(fontSize: 16)),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                _miniBadge('${exercise.sets} SETS'),
                const SizedBox(width: 8),
                _miniBadge('${exercise.reps} REPS'),
              ],
            ),
          ),
          children: [
            Container(
              margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, size: 18, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text('FORM & TECHNIQUE', style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w900)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...exercise.instructions.map((step) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: Icon(Icons.circle, size: 5, color: AppColors.primary),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(step, style: AppTextStyles.body.copyWith(fontSize: 14, height: 1.5, color: AppColors.textSecondary))),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.divider.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text, style: AppTextStyles.caption.copyWith(fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}
