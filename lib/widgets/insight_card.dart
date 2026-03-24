import 'package:flutter/material.dart';
import '../utils/constants.dart';

class InsightCard extends StatelessWidget {
  final List<String> insights;

  const InsightCard({
    super.key,
    required this.insights,
  });

  @override
  Widget build(BuildContext context) {
    if (insights.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.auto_awesome_rounded, size: 18, color: AppColors.secondary),
            const SizedBox(width: 8),
            Text(
              'SMART INSIGHTS',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.0,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        ...insights.map((insight) => Container(
          margin: const EdgeInsets.only(bottom: AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: AppShadows.soft,
            border: Border.all(color: AppColors.secondary.withOpacity(0.05)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Container(
                   padding: const EdgeInsets.all(10),
                   decoration: BoxDecoration(
                     color: AppColors.secondary.withOpacity(0.1),
                     borderRadius: BorderRadius.circular(12),
                   ),
                   child: const Icon(Icons.tips_and_updates_rounded, size: 20, color: AppColors.secondary),
                 ),
                 const SizedBox(width: AppSpacing.lg),
                 Expanded(
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text(
                         insight,
                         style: AppTextStyles.bodyBold.copyWith(fontSize: 15, color: AppColors.textPrimary),
                       ),
                       const SizedBox(height: 4),
                       Text(
                         'Based on your recent activity',
                         style: AppTextStyles.caption.copyWith(fontSize: 11),
                       ),
                     ],
                   ),
                 ),
              ],
            ),
          ),
        )),
      ],
    );
  }
}
