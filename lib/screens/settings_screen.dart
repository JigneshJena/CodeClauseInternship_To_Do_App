import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../services/hive_service.dart';
import '../models/task.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ValueListenableBuilder(
        valueListenable: HiveService.getSettingsBox().listenable(),
        builder: (context, Box box, _) {
          final isDarkMode = box.get('isDarkMode', defaultValue: false);
          final userName = box.get('userName', defaultValue: 'User');
          final dailyGoal = box.get('dailyGoal', defaultValue: 5);
          final defaultPriority = box.get('defaultPriority', defaultValue: 'medium');

          return ListView(
            children: [
              _buildSectionHeader(context, 'Appearance'),
              SwitchListTile(
                secondary: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
                title: const Text('Dark Mode'),
                value: isDarkMode,
                onChanged: (val) {
                  HiveService.setDarkMode(val);
                },
              ),
              const Divider(),
              _buildSectionHeader(context, 'Personalization'),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('User Name'),
                subtitle: Text(userName),
                trailing: const Icon(Icons.edit, size: 20),
                onTap: () => _showEditNameDialog(context, userName),
              ),
              ListTile(
                leading: const Icon(Icons.flag),
                title: const Text('Daily Goal'),
                subtitle: Text('$dailyGoal tasks'),
                trailing: const Icon(Icons.edit, size: 20),
                onTap: () => _showEditGoalDialog(context, dailyGoal),
              ),
              ListTile(
                leading: const Icon(Icons.priority_high),
                title: const Text('Default Priority'),
                subtitle: Text(defaultPriority.toString().toUpperCase()),
                trailing: const Icon(Icons.arrow_drop_down),
                onTap: () => _showPriorityDialog(context, defaultPriority),
              ),
              const Divider(),
              _buildSectionHeader(context, 'Data'),
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text('Clear Completed Tasks'),
                onTap: () {
                  _clearCompletedTasks(context);
                },
              ),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text('Clear All Data', style: TextStyle(color: Colors.red)),
            onTap: () {
              _clearAllData(context);
            },
          ),
          const Divider(),
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('App Version'),
                subtitle: Text('1.0.0'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _clearCompletedTasks(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Completed?'),
        content: const Text('This will delete all completed tasks.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final box = HiveService.getTasksBox();
              final Map<dynamic, Task> map = box.toMap().cast<dynamic, Task>();
              final List<dynamic> keys = [];
              map.forEach((key, value) {
                if (value.isCompleted) {
                  keys.add(key);
                }
              });
              
              await box.deleteAll(keys);
              
              if (!context.mounted) return;
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Completed tasks cleared')),
              );
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _clearAllData(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data?'),
        content: const Text('This will delete ALL tasks and categories. This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await HiveService.getTasksBox().clear();
              await HiveService.getCategoriesBox().clear();
              if (!context.mounted) return;
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All data cleared')),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showEditNameDialog(BuildContext context, String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              HiveService.setUserName(controller.text);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showEditGoalDialog(BuildContext context, int currentGoal) {
    final controller = TextEditingController(text: currentGoal.toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Daily Task Goal'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Goal'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              final goal = int.tryParse(controller.text) ?? 5;
              HiveService.setDailyGoal(goal);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showPriorityDialog(BuildContext context, String currentPriority) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Default Priority'),
        children: ['high', 'medium', 'low'].map((priority) {
          return SimpleDialogOption(
            onPressed: () {
              HiveService.setDefaultPriority(priority);
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.circle,
                    color: _getPriorityColor(priority),
                    size: 16,
                  ),
                  const SizedBox(width: 12),
                  Text(priority.toUpperCase()),
                  if (priority == currentPriority) ...[
                    const Spacer(),
                    const Icon(Icons.check, size: 16),
                  ],
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high': return Colors.red;
      case 'medium': return Colors.orange;
      case 'low': return Colors.blue;
      default: return Colors.grey;
    }
  }
}
