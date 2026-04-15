import 'package:flutter/material.dart';

class Task {
  final String id;
  final String title;
  final String? subtitle;
  final String time;
  final bool isDone;
  final String category;
  final Color tagBackground;
  final Color tagTextColor;

  const Task({
    required this.id,
    required this.title,
    this.subtitle,
    required this.time,
    required this.isDone,
    required this.category,
    required this.tagBackground,
    required this.tagTextColor,
  });

  Task copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? time,
    bool? isDone,
    String? category,
    Color? tagBackground,
    Color? tagTextColor,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      time: time ?? this.time,
      isDone: isDone ?? this.isDone,
      category: category ?? this.category,
      tagBackground: tagBackground ?? this.tagBackground,
      tagTextColor: tagTextColor ?? this.tagTextColor,
    );
  }
}