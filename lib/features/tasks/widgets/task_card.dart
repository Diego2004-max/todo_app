import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 15,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: task.isDone ? AppColors.accentGreen : Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: task.isDone
                  ? null
                  : Border.all(
                      color: AppColors.border,
                      width: 1,
                    ),
            ),
            child: task.isDone
                ? const Icon(
                    Icons.check,
                    size: 16,
                    color: Colors.white,
                  )
                : null,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: AppTextStyles.taskTitle,
                ),
                if (task.subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    task.subtitle!,
                    style: AppTextStyles.taskSubtitle,
                  ),
                ],
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: task.tagBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              task.time,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: task.tagTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}