import 'package:flutter/material.dart';
import '../utils/constants.dart';

class StreakCard extends StatelessWidget {
  final Map<String, int> streaks;

  const StreakCard({super.key, required this.streaks});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.soft,
      ),
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl, horizontal: AppSpacing.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStreakItem('Workout', streaks['workout'] ?? 0, Icons.bolt_rounded, AppColors.primary),
          _buildStreakItem('Steps', streaks['steps'] ?? 0, Icons.directions_walk_rounded, AppColors.success),
          _buildStreakItem('Water', streaks['water'] ?? 0, Icons.water_drop_rounded, Colors.blue),
        ],
      ),
    );
  }

  Widget _buildStreakItem(String label, int count, IconData icon, Color color) {
    final isActive = count > 0;
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isActive ? color.withOpacity(0.1) : AppColors.surfaceVariant,
                shape: BoxShape.circle,
              ),
            ),
            Icon(icon, color: isActive ? color : AppColors.textHint, size: 24),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          '$count DAYS',
          style: AppTextStyles.bodyBold.copyWith(
            fontSize: 16,
            color: isActive ? AppColors.textPrimary : AppColors.textHint,
          ),
        ),
        Text(
          label.toUpperCase(),
          style: AppTextStyles.caption.copyWith(fontSize: 10, letterSpacing: 1.0, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
