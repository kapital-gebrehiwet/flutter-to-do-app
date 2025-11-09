// Statistics Screen - Shows detailed statistics about todos
import 'package:flutter/material.dart';
import '../models/todo_model.dart';

class StatsScreen extends StatelessWidget {
  final List<TodoModel> todos;

  const StatsScreen({super.key, required this.todos});

  @override
  Widget build(BuildContext context) {
    final total = todos.length;
    final completed = todos.where((t) => t.isCompleted).length;
    final active = todos.where((t) => !t.isCompleted).length;
    // Helper method to check if a date is overdue (compares only date, not time)
    // Overdue means: due date is in the PAST (before today)
    bool isOverdue(DateTime? dueDate, bool isCompleted) {
      if (dueDate == null || isCompleted) return false;
      
      // Get today's date at midnight (00:00:00) in local time
      final now = DateTime.now();
      final todayDate = DateTime(now.year, now.month, now.day);
      
      // Get due date at midnight (00:00:00) - normalize to local time
      final dueDateOnly = DateTime(dueDate.year, dueDate.month, dueDate.day);
      
      // Overdue ONLY if due date is BEFORE today (past date)
      return dueDateOnly.isBefore(todayDate);
    }

    final overdue = todos.where((t) => 
        isOverdue(t.dueDate, t.isCompleted)).length;

    // Category statistics
    final categoryStats = <TodoCategory, int>{};
    for (var category in TodoCategory.values) {
      categoryStats[category] = todos
          .where((t) => t.category == category)
          .length;
    }

    // Priority statistics
    final priorityStats = <TodoPriority, int>{};
    for (var priority in TodoPriority.values) {
      priorityStats[priority] = todos
          .where((t) => t.priority == priority)
          .length;
    }

    // Completion rate
    final completionRate = total > 0 ? (completed / total * 100) : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overview Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Overview',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _StatItem(
                            label: 'Total',
                            value: total.toString(),
                            icon: Icons.list_alt,
                            color: Colors.blue,
                          ),
                        ),
                        Expanded(
                          child: _StatItem(
                            label: 'Active',
                            value: active.toString(),
                            icon: Icons.pending_actions,
                            color: Colors.orange,
                          ),
                        ),
                        Expanded(
                          child: _StatItem(
                            label: 'Completed',
                            value: completed.toString(),
                            icon: Icons.check_circle,
                            color: Colors.green,
                          ),
                        ),
                        Expanded(
                          child: _StatItem(
                            label: 'Overdue',
                            value: overdue.toString(),
                            icon: Icons.warning,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    LinearProgressIndicator(
                      value: completionRate / 100,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        completionRate >= 50 ? Colors.green : Colors.orange,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Completion Rate: ${completionRate.toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Category Statistics
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'By Category',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    ...categoryStats.entries.map((entry) {
                      final percentage = total > 0
                          ? (entry.value / total * 100)
                          : 0.0;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      entry.key.icon,
                                      color: entry.key.color,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(entry.key.displayName),
                                  ],
                                ),
                                Text(
                                  '${entry.value} (${percentage.toStringAsFixed(1)}%)',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            LinearProgressIndicator(
                              value: percentage / 100,
                              backgroundColor: Colors.grey[200],
                              valueColor: AlwaysStoppedAnimation<Color>(
                                entry.key.color,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Priority Statistics
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'By Priority',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    ...priorityStats.entries.map((entry) {
                      final percentage = total > 0
                          ? (entry.value / total * 100)
                          : 0.0;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      entry.key.icon,
                                      color: entry.key.color,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(entry.key.displayName),
                                  ],
                                ),
                                Text(
                                  '${entry.value} (${percentage.toStringAsFixed(1)}%)',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            LinearProgressIndicator(
                              value: percentage / 100,
                              backgroundColor: Colors.grey[200],
                              valueColor: AlwaysStoppedAnimation<Color>(
                                entry.key.color,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}

