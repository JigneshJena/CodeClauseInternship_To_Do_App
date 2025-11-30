import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';
import '../models/category.dart';

class HiveService {
  static const String tasksBoxName = 'tasks';
  static const String categoriesBoxName = 'categories';
  static const String settingsBoxName = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskAdapter());
    Hive.registerAdapter(CategoryAdapter());
    await Hive.openBox<Task>(tasksBoxName);
    await Hive.openBox<Category>(categoriesBoxName);
    await Hive.openBox(settingsBoxName);
    await _addDefaultCategories();
  }

  static Future<void> _addDefaultCategories() async {
    final box = Hive.box<Category>(categoriesBoxName);
    if (box.isEmpty) {
      await box.addAll([
        Category(id: '1', name: 'Work', colorCode: '#3B82F6', icon: '💼'),
        Category(id: '2', name: 'Personal', colorCode: '#10B981', icon: '🏠'),
        Category(id: '3', name: 'Shopping', colorCode: '#F59E0B', icon: '🛒'),
        Category(id: '4', name: 'Health', colorCode: '#EF4444', icon: '❤️'),
        Category(id: '5', name: 'Learning', colorCode: '#8B5CF6', icon: '📚'),
        Category(id: '6', name: 'Finance', colorCode: '#10B981', icon: '💰'),
        Category(id: '7', name: 'Goals', colorCode: '#EC4899', icon: '🎯'),
        Category(id: '8', name: 'Creative', colorCode: '#F97316', icon: '🎨'),
        Category(id: '9', name: 'Social', colorCode: '#06B6D4', icon: '👥'),
        Category(id: '10', name: 'Fitness', colorCode: '#84CC16', icon: '🏋️'),
        Category(id: '11', name: 'Cooking', colorCode: '#F43F5E', icon: '🍳'),
        Category(id: '12', name: 'Travel', colorCode: '#6366F1', icon: '🚗'),
      ]);
    }
  }

  static Box<Task> getTasksBox() => Hive.box<Task>(tasksBoxName);
  static Box<Category> getCategoriesBox() => Hive.box<Category>(categoriesBoxName);

  static Future<void> addTask(Task task) async {
    await getTasksBox().add(task);
  }

  static Future<void> updateTask(int index, Task task) async {
    await getTasksBox().putAt(index, task);
  }

  static Future<void> deleteTask(int index) async {
    await getTasksBox().deleteAt(index);
  }

  static List<Task> getAllTasks() {
    return getTasksBox().values.toList();
  }

  static List<Task> getTasksByPriority(String priority) {
    return getTasksBox().values.where((task) => task.priority == priority).toList();
  }

  static List<Task> getCompletedTasks() {
    return getTasksBox().values.where((task) => task.isCompleted).toList();
  }

  static Future<void> addCategory(Category category) async {
    await getCategoriesBox().add(category);
  }

  static List<Category> getAllCategories() {
    return getCategoriesBox().values.toList();
  }
  
  static Future<void> updateCategory(int index, Category category) async {
    await getCategoriesBox().putAt(index, category);
  }

  static Future<void> deleteCategory(int index) async {
    await getCategoriesBox().deleteAt(index);
  }

  static Box getSettingsBox() => Hive.box(settingsBoxName);

  static bool isDarkMode() {
    return getSettingsBox().get('isDarkMode', defaultValue: false);
  }

  static Future<void> setDarkMode(bool isDark) async {
    await getSettingsBox().put('isDarkMode', isDark);
  }

  static String getUserName() {
    return getSettingsBox().get('userName', defaultValue: 'User');
  }

  static Future<void> setUserName(String name) async {
    await getSettingsBox().put('userName', name);
  }

  static String getDefaultPriority() {
    return getSettingsBox().get('defaultPriority', defaultValue: 'medium');
  }

  static Future<void> setDefaultPriority(String priority) async {
    await getSettingsBox().put('defaultPriority', priority);
  }

  static int getDailyGoal() {
    return getSettingsBox().get('dailyGoal', defaultValue: 5);
  }

  static Future<void> setDailyGoal(int goal) async {
    await getSettingsBox().put('dailyGoal', goal);
  }
}
