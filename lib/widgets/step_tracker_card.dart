import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/progress_provider.dart';
import '../providers/user_provider.dart';
import '../utils/constants.dart';

class StepTrackerCard extends StatelessWidget {
  const StepTrackerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressProvider>(
      builder: (context, progressProvider, child) {
        final steps = progressProvider.todaysProgress?.steps ?? 0;
        final calories = progressProvider.todaysProgress?.caloriesBurned ?? 0;
        final isTracking = progressProvider.isTracking;
        final duration = progressProvider.sessionDurationSeconds;
        
        // Calculate distance for display (re-calculate from steps for accuracy consistency)
        final userProvider = context.read<UserProvider>();
        final heightCm = userProvider.user?.height ?? 175.0;
        final stepLengthM = (heightCm * 0.415) / 100;
        final distanceKm = (steps * stepLengthM) / 1000;

        return Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: AppShadows.medium,
          ),
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl, horizontal: AppSpacing.lg),
          child: Column(
            children: [
              Text(
                'ACTIVITY STATUS',
                style: AppTextStyles.caption.copyWith(
                  letterSpacing: 4.0,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              
              // Radical Large Progress Ring
              Stack(
                alignment: Alignment.center,
                children: [
                  // Outer Glow / Shadow for depth
                  Container(
                    width: 260,
                    height: 260,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.1),
                          blurRadius: 50,
                          spreadRadius: 10,
                        )
                      ],
                    ),
                  ),
                  // Background Track
                  const SizedBox(
                    height: 240,
                    width: 240,
                    child: CircularProgressIndicator(
                      value: 1.0,
                      strokeWidth: 24,
                      color: AppColors.surfaceVariant,
                    ),
                  ),
                  // Progress Ring with Gradient-like feel (using strokeCap round)
                  SizedBox(
                    height: 240,
                    width: 240,
                    child: CircularProgressIndicator(
                      value: (steps / 10000).clamp(0.01, 1.0),
                      strokeWidth: 24,
                      strokeCap: StrokeCap.round,
                      color: AppColors.primary,
                    ),
                  ),
                  // Center Content
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$steps',
                        style: AppTextStyles.headline1.copyWith(
                          fontSize: 56,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -2,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'STEPS TODAY',
                        style: AppTextStyles.caption.copyWith(
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textHint,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (isTracking)
                        _buildTrackingBadge(duration)
                      else
                        Text(
                          'GOAL: 10,000',
                          style: AppTextStyles.caption.copyWith(
                            fontSize: 10,
                            color: AppColors.success,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
              
              const SizedBox(height: AppSpacing.xxl),
              
              // Horizontal Stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildDeepStat('DISTANCE', distanceKm.toStringAsFixed(2), 'KM', Icons.map_rounded),
                  _buildDeepStat('CALORIES', '$calories', 'KCAL', Icons.local_fire_department_rounded),
                  _buildDeepStat('ACTIVE TIME', '${duration ~/ 60}', 'MIN', Icons.timer_rounded),
                ],
              ),
              
              const SizedBox(height: AppSpacing.xl),
              
              // High-Impact CTA
              SizedBox(
                width: 240,
                child: ElevatedButton.icon(
                  onPressed: () => isTracking ? progressProvider.stopTracking() : progressProvider.startTracking(),
                  icon: Icon(isTracking ? Icons.stop_circle_rounded : Icons.play_circle_filled_rounded, size: 28),
                  label: Text(isTracking ? 'STOP TRACKING' : 'START WALK'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isTracking ? AppColors.textPrimary : AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    elevation: 12,
                    shadowColor: (isTracking ? AppColors.textPrimary : AppColors.primary).withOpacity(0.4),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTrackingBadge(int seconds) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _formatDuration(seconds),
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.w900,
              fontSize: 12,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeepStat(String label, String value, String unit, IconData icon) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: AppTextStyles.headline3.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(width: 2),
            Text(
              unit,
              style: AppTextStyles.caption.copyWith(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(color: AppColors.textHint, fontSize: 11),
        ),
      ],
    );
  }

  String _formatDuration(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}
