import '../../../core/theme/app_colors.dart';
import '../domain/models/task.dart';
import 'task_model.dart';
import 'supabase_task_service.dart';
import 'package:flutter/material.dart';

class TaskRepository {
  final SupabaseTaskService service;

  TaskRepository(this.service);

  Future<List<Task>> getTasks() async {
    final data = await service.getTasks();

    if (data.isEmpty) {
      return _fallbackTasks;
    }

    return data.map(_mapModelToTask).toList();
  }

  Task _mapModelToTask(TaskModel model) {
    return Task(
      id: model.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: model.title,
      subtitle: model.description,
      time: model.time,
      isDone: model.isCompleted,
      category: model.category,
      tagBackground: _tagBackground(model.category),
      tagTextColor: _tagTextColor(model.category),
    );
  }

  Color _tagBackground(String category) {
    switch (category.toLowerCase()) {
      case 'healthy':
      case 'sport':
        return AppColors.creamSoft;
      case 'job':
      case 'design':
      case 'education':
        return AppColors.mintSoft;
      default:
        return AppColors.blueSoft;
    }
  }

  Color _tagTextColor(String category) {
    switch (category.toLowerCase()) {
      case 'healthy':
      case 'sport':
        return AppColors.orangeDark;
      case 'job':
      case 'design':
      case 'education':
        return AppColors.greenDark;
      default:
        return AppColors.primaryGreen;
    }
  }

  static final List<Task> _fallbackTasks = [
    const Task(
      id: '1',
      title: 'Morning Workout',
      subtitle: '45 mins cardio',
      time: '8 A.M',
      isDone: false,
      category: 'Healthy',
      tagBackground: AppColors.creamSoft,
      tagTextColor: AppColors.orangeDark,
    ),
    const Task(
      id: '2',
      title: 'Reading Book',
      subtitle: 'Chapter 4-5',
      time: '10 A.M',
      isDone: false,
      category: 'Education',
      tagBackground: AppColors.mintSoft,
      tagTextColor: AppColors.greenDark,
    ),
    const Task(
      id: '3',
      title: 'Job Tasks',
      subtitle: 'Client review',
      time: '11 A.M',
      isDone: false,
      category: 'Job',
      tagBackground: AppColors.mintSoft,
      tagTextColor: AppColors.greenDark,
    ),
    const Task(
      id: '4',
      title: 'Eating Breakfast',
      subtitle: 'Healthy meal',
      time: '6 A.M',
      isDone: true,
      category: 'Healthy',
      tagBackground: AppColors.mintSoft,
      tagTextColor: AppColors.greenDark,
    ),
  ];
}