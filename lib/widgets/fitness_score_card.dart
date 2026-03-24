import 'package:flutter/material.dart';
import '../utils/constants.dart';

class FitnessScoreCard extends StatelessWidget {
  final int score;
  final VoidCallback? onTap;

  const FitnessScoreCard({
    super.key,
    required this.score,
    this.onTap,
  });

  Color _getScoreColor() {
    if (score >= 80) return AppColors.success;
    if (score >= 50) return AppColors.warning;
    return AppColors.error;
  }

  String _getScoreLabel() {
    if (score >= 80) return 'Excellent';
    if (score >= 50) return 'Good';
    return 'Action Needed';
  }

  @override
  Widget build(BuildContext context) {
    final color = _getScoreColor();
    
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.medium,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'TOTAL PERFORMANCE',
                style: AppTextStyles.caption.copyWith(
                  letterSpacing: 4.0,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textHint,
                ),
              ),
              const SizedBox(height: 30),
              
              // Radical Large Ring
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.15),
                          blurRadius: 40,
                          spreadRadius: 5,
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 160,
                    height: 160,
                    child: CircularProgressIndicator(
                      value: score / 100,
                      backgroundColor: color.withOpacity(0.05),
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                      strokeWidth: 16,
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$score',
                        style: AppTextStyles.headline1.copyWith(
                          fontSize: 64,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -2,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'PTS',
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w900,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              
              const SizedBox(height: 30),
              
              // Status Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  _getScoreLabel().toUpperCase(),
                  style: AppTextStyles.headline3.copyWith(
                    color: color,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.0,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'YOUR FITNESS SCORE IS ${score >= 80 ? 'EXCEPTIONAL' : 'IMPROVING'}. KEEP PUSHING!',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
