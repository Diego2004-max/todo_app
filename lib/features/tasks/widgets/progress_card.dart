import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            height: 92,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 92,
                  height: 92,
                  child: CircularProgressIndicator(
                    value: 0.84,
                    strokeWidth: 8,
                    backgroundColor: AppColors.progressBg,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.accentGreen,
                    ),
                  ),
                ),
                const Text(
                  '84%',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Weekly Tasks',
                  style: AppTextStyles.weeklyLabel,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Great Progress!',
                  style: AppTextStyles.progressTitle,
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('32', style: AppTextStyles.statNumberGreen),
                        SizedBox(height: 4),
                        Text('COMPLETED', style: AppTextStyles.statLabel),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 18),
                      width: 1,
                      height: 34,
                      color: AppColors.divider,
                    ),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('6', style: AppTextStyles.statNumberDark),
                        SizedBox(height: 4),
                        Text('REMAINING', style: AppTextStyles.statLabel),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}