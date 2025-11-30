# Flutter Task Manager Walkthrough

## Overview
This is a modern, offline-first Task Manager application built with Flutter and Hive. It features a dashboard with real-time statistics, task management (add, edit, delete, complete), category management, and a detailed statistics screen.

## Features Implemented
- **Dashboard**: Real-time stats, recent tasks, and priority breakdown.
- **Tasks**: List view with search, filter (All, Pending, Completed), and swipe actions (Edit, Delete).
- **Add/Edit Task**: Form with title, description, priority selector, category dropdown, and due date picker.
- **Categories**: Grid view of categories with task counts. Add/Edit/Delete categories.
- **Statistics**: Completion rate chart, priority breakdown, and category breakdown.
- **Settings**: Clear completed tasks, clear all data.
- **Data Persistence**: Uses Hive for fast, offline storage.

## Project Structure
- `lib/models`: Hive models for `Task` and `Category`.
- `lib/services`: `HiveService` for database operations.
- `lib/screens`: UI screens for Dashboard, Tasks, Categories, Stats, etc.
- `lib/widgets`: Reusable widgets like `TaskCard`, `StatCard`, `PriorityChip`.

## Verification Steps

### 1. Initial Setup
- Run `flutter pub get` to install dependencies.
- Run `flutter pub run build_runner build` to generate Hive adapters (already done).
- Run the app on an emulator or device: `flutter run`.

### 2. Dashboard
- Verify the current date is displayed.
- Verify "Total Tasks", "Completed", "Pending", "High Priority" cards show 0 initially (or default values).
- Verify "Recent Tasks" shows "No tasks yet".

### 3. Adding a Task
- Tap the "+" FAB.
- Enter Title "Buy Groceries".
- Select Priority "High".
- Select Category "Shopping".
- Pick a Due Date.
- Tap "Create Task".
- Verify you are returned to the previous screen and the task appears in "Recent Tasks" and "Tasks" tab.
- Verify Dashboard stats update immediately.

### 4. Managing Tasks
- Go to "Tasks" tab.
- Swipe left on a task to Edit or Delete.
- Tap the checkbox to mark as completed.
- Verify the task appearance changes (strikethrough, green check).
- Use the Search bar to find a task.
- Use the Filter chips to view "Completed" tasks.

### 5. Categories
- Go to "Categories" tab.
- Verify default categories (Work, Personal, Shopping, Health) exist.
- Tap "+" to add a new category "Fitness" with an emoji.
- Verify the new category appears in the grid.
- Long press a category to delete it.

### 6. Statistics
- Go to "Stats" tab.
- Verify the Completion Rate circle updates as you complete tasks.
- Verify the "Tasks by Priority" and "Tasks by Category" lists reflect your data.

### 7. Settings
- Go to Dashboard -> Settings icon (top right).
- Tap "Clear Completed Tasks" and confirm. Verify completed tasks are gone.
- Tap "Clear All Data" and confirm. Verify the app resets to empty state (default categories will be re-added on restart or if logic handles it).

### 8. Overflow Fix Verification
- Check Dashboard `StatCards` on small screens or by resizing the window.
- Ensure no yellow/black striped overflow warning appears.
- Verify text truncates gracefully if too long.

### 9. Dark Mode Verification
- Go to Settings.
- Toggle "Dark Mode".
- Verify the app switches to a dark theme (dark background, light text).
- Check Dashboard, Tasks, and Add Task screens for visibility.
- Restart the app and verify the theme preference persists.

### 10. New Features Verification
- **Categories**: Clear app data and restart. Verify 12 default categories (Work, Personal, Shopping, Health, Learning, Finance, Goals, Creative, Social, Fitness, Cooking, Travel) appear with correct colors/icons.
- **Settings**:
  - Edit "User Name" and "Daily Goal". Restart app to verify persistence.
  - Change "Default Priority". Go to "Add Task" screen and verify the default selection matches.
- **Refined Dark Mode**:
  - Toggle Dark Mode.
  - Verify background is deep navy (`#0F172A`).
  - Verify cards have a subtle blue glow/shadow.
  - Verify text contrast is high and readable.

### 11. Dark Mode Visibility Verification
- **Toggle Dark Mode** in Settings.
- **Task Cards**: Verify task cards display with dark background and light, readable text.
- **Search Bar**: Verify the search bar is visible with appropriate contrast.
- **Filter Chips**: Verify unselected filter chips are readable.
- **Categories Screen**: Verify category cards have good visibility and text contrast.
- **Add/Edit Task**: Verify all input fields, labels, and borders are clearly visible.
- **Empty States**: Verify "No tasks found" messages are visible.

## Notes
- The app uses `Hive` for local storage, so data persists across app restarts.
- `ValueListenableBuilder` is used extensively for reactive UI updates.
- Dark Mode preference is stored in a separate `settings` Hive box.
- All UI components now use theme-aware colors for proper visibility in both Light and Dark modes.
