import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../services/hive_service.dart';
import '../models/task.dart';
import '../widgets/stat_card.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: HiveService.getTasksBox().listenable(),
          builder: (context, Box<Task> box, _) {
            final tasks = box.values.toList();
            final totalTasks = tasks.length;
            final completedTasks = tasks.where((t) => t.isCompleted).length;
            final pendingTasks = totalTasks - completedTasks;
            final highPriorityTasks = tasks.where((t) => t.priority == 'high' && !t.isCompleted).length;
            
            // Recent tasks (last 5)
            final recentTasks = tasks.toList()
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
            final recent5 = recentTasks.take(5).toList();

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with Welcome Message
                  ValueListenableBuilder(
                    valueListenable: HiveService.getSettingsBox().listenable(),
                    builder: (context, Box settingsBox, _) {
                      final userName = settingsBox.get('userName', defaultValue: 'User');
                      final greeting = _getGreeting();
                      
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  DateFormat('EEEE, MMMM d').format(DateTime.now()),
                                  style: TextStyle(
                                    color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '$greeting, $userName! 👋',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).textTheme.titleLarge?.color,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.settings),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const SettingsScreen()),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // Stats Grid
                  Row(
                    children: [
                      StatCard(
                        title: 'Total Tasks',
                        value: totalTasks.toString(),
                        icon: Icons.assignment,
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 16),
                      StatCard(
                        title: 'Completed',
                        value: completedTasks.toString(),
                        icon: Icons.check_circle,
                        color: Colors.green,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      StatCard(
                        title: 'Pending',
                        value: pendingTasks.toString(),
                        icon: Icons.timer,
                        color: Colors.orange,
                      ),
                      const SizedBox(width: 16),
                      StatCard(
                        title: 'High Priority',
                        value: highPriorityTasks.toString(),
                        icon: Icons.priority_high,
                        color: Colors.red,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Recent Tasks
                  const Text(
                    'Recent Tasks',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  if (recent5.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: Text('No tasks yet. Start by adding one!'),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: recent5.length,
                      itemBuilder: (context, index) {
                        final task = recent5[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: Container(
                              width: 4,
                              height: 40,
                              color: _getPriorityColor(task.priority),
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                                color: task.isCompleted 
                                    ? Colors.grey 
                                    : Theme.of(context).textTheme.bodyLarge?.color,
                              ),
                            ),
                            subtitle: Text(
                              task.category,
                              style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7)),
                            ),
                            trailing: task.isCompleted
                                ? const Icon(Icons.check_circle, color: Colors.green)
                                : Icon(Icons.circle_outlined, color: Theme.of(context).disabledColor),
                          ),
                        );
                      },
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }
}
