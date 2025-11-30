# Implementation Plan - Fix Dark Mode Visibility

## Goal Description
Fix visibility issues in Dark Mode where text and backgrounds are hardcoded to light-mode specific colors (e.g., `Colors.white`, `Colors.black87`).

## Proposed Changes

### Widgets
#### [MODIFY] [task_card.dart](file:///m:/Android_Projects/todo_code/lib/widgets/task_card.dart)
- Change container background to `Theme.of(context).cardTheme.color`.
- Change text colors to use `Theme.of(context).textTheme`.
- Update shadow color to be dynamic or use `Theme.of(context).cardTheme.shadowColor`.

### Screens
#### [MODIFY] [tasks_screen.dart](file:///m:/Android_Projects/todo_code/lib/screens/tasks_screen.dart)
- Update Search Bar `fillColor` to `Theme.of(context).cardTheme.color` or `inputDecorationTheme.fillColor`.
- Update Filter Chips to use dynamic colors for background and text.
- Update Empty State icon/text colors.

#### [MODIFY] [add_task_screen.dart](file:///m:/Android_Projects/todo_code/lib/screens/add_task_screen.dart)
- Verify and fix any hardcoded colors in form fields or background.

#### [MODIFY] [categories_screen.dart](file:///m:/Android_Projects/todo_code/lib/screens/categories_screen.dart)
- Check `CategoryCard` for similar issues.

## Verification Plan

### Manual Verification
1. **Dark Mode Toggle**: Switch to Dark Mode.
2. **Task List**: Verify Task Cards have dark background and light text.
3. **Search Bar**: Verify input field is visible and text is readable.
4. **Filter Chips**: Verify unselected chips are visible and readable.
5. **Add Task**: Check if input fields are readable.
