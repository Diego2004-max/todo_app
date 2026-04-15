import 'package:flutter/material.dart';

class Task {
  final String title;
  final String? subtitle;
  final String time;
  final bool isDone;
  final Color tagBackground;
  final Color tagTextColor;

  const Task({
    required this.title,
    this.subtitle,
    required this.time,
    required this.isDone,
    required this.tagBackground,
    required this.tagTextColor,
  });
}