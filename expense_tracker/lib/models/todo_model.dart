// Todo Model - Represents a single todo item
import 'package:flutter/material.dart';

class TodoModel {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime? dueDate;
  final TodoCategory category;
  final TodoPriority priority;
  final bool isCompleted;
  final DateTime? completedAt;

  TodoModel({
    required this.id,
    required this.title,
    this.description = '',
    required this.createdAt,
    this.dueDate,
    this.category = TodoCategory.personal,
    this.priority = TodoPriority.medium,
    this.isCompleted = false,
    this.completedAt,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'category': category.name,
      'priority': priority.name,
      'isCompleted': isCompleted,
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  // Create from JSON
  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      category: TodoCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => TodoCategory.personal,
      ),
      priority: TodoPriority.values.firstWhere(
        (e) => e.name == json['priority'],
        orElse: () => TodoPriority.medium,
      ),
      isCompleted: json['isCompleted'] as bool? ?? false,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }

  // Create a copy with modified fields
  TodoModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? dueDate,
    TodoCategory? category,
    TodoPriority? priority,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

// Todo Categories
enum TodoCategory {
  personal,
  work,
  shopping,
  health,
  education,
  other;

  String get displayName {
    switch (this) {
      case TodoCategory.personal:
        return 'Personal';
      case TodoCategory.work:
        return 'Work';
      case TodoCategory.shopping:
        return 'Shopping';
      case TodoCategory.health:
        return 'Health';
      case TodoCategory.education:
        return 'Education';
      case TodoCategory.other:
        return 'Other';
    }
  }

  IconData get icon {
    switch (this) {
      case TodoCategory.personal:
        return Icons.person;
      case TodoCategory.work:
        return Icons.work;
      case TodoCategory.shopping:
        return Icons.shopping_cart;
      case TodoCategory.health:
        return Icons.favorite;
      case TodoCategory.education:
        return Icons.school;
      case TodoCategory.other:
        return Icons.category;
    }
  }

  Color get color {
    switch (this) {
      case TodoCategory.personal:
        return Colors.blue;
      case TodoCategory.work:
        return Colors.orange;
      case TodoCategory.shopping:
        return Colors.green;
      case TodoCategory.health:
        return Colors.red;
      case TodoCategory.education:
        return Colors.purple;
      case TodoCategory.other:
        return Colors.grey;
    }
  }
}

// Todo Priority Levels
enum TodoPriority {
  low,
  medium,
  high;

  String get displayName {
    switch (this) {
      case TodoPriority.low:
        return 'Low';
      case TodoPriority.medium:
        return 'Medium';
      case TodoPriority.high:
        return 'High';
    }
  }

  Color get color {
    switch (this) {
      case TodoPriority.low:
        return Colors.green;
      case TodoPriority.medium:
        return Colors.orange;
      case TodoPriority.high:
        return Colors.red;
    }
  }

  IconData get icon {
    switch (this) {
      case TodoPriority.low:
        return Icons.arrow_downward;
      case TodoPriority.medium:
        return Icons.remove;
      case TodoPriority.high:
        return Icons.arrow_upward;
    }
  }
}

// Import for IconData and Color


