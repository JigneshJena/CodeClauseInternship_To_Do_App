import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../services/hive_service.dart';
import '../models/task.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: ValueListenableBuilder(
        valueListenable: HiveService.getTasksBox().listenable(),
        builder: (context, Box<Task> box, _) {
          final tasks = box.values.toList();
          final totalTasks = tasks.length;
          final completedTasks = tasks.where((t) => t.isCompleted).length;
          final completionRate = totalTasks == 0 ? 0.0 : completedTasks / totalTasks;
          
          final highPriority = tasks.where((t) => t.priority == 'high').length;
          final mediumPriority = tasks.where((t) => t.priority == 'medium').length;
          final lowPriority = tasks.where((t) => t.priority == 'low').length;

          // Group by category
          final Map<String, int> categoryCounts = {};
          for (var task in tasks) {
            categoryCounts[task.category] = (categoryCounts[task.category] ?? 0) + 1;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Completion Rate
                Center(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 150,
                        width: 150,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: completionRate,
                              strokeWidth: 12,
                              backgroundColor: Theme.of(context).dividerColor.withValues(alpha: 0.3),
                              color: Theme.of(context).primaryColor,
                            ),
                            Center(
                              child: Text(
                                '${(completionRate * 100).toInt()}%',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).textTheme.titleLarge?.color,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Completion Rate',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Priority Breakdown
                const Text(
                  'Tasks by Priority',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildPriorityBar('High Priority', highPriority, totalTasks, Colors.red),
                const SizedBox(height: 12),
                _buildPriorityBar('Medium Priority', mediumPriority, totalTasks, Colors.orange),
                const SizedBox(height: 12),
                _buildPriorityBar('Low Priority', lowPriority, totalTasks, Colors.blue),
                
                const SizedBox(height: 32),

                // Category Breakdown
                const Text(
                  'Tasks by Category',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ...categoryCounts.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(child: Text(entry.key, style: const TextStyle(fontSize: 16))),
                        Text(
                          '${entry.value} tasks', 
                          style: TextStyle(
                            color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPriorityBar(String label, int count, int total, Color color) {
    final double percentage = total == 0 ? 0.0 : count / total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text('$count tasks'),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: percentage,
          backgroundColor: color.withValues(alpha: 0.1),
          color: color,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}
