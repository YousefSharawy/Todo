import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

// ==================== States ====================

class TaskDetailsState extends Equatable {
  final TaskEntity task;
  final bool isCompleted;
  final List<bool> subtasksStatus;
  final bool isEditingTitle;
  final bool isEditingDescription;
  final String currentTitle;
  final String currentDescription;

  const TaskDetailsState({
    required this.task,
    required this.isCompleted,
    required this.subtasksStatus,
    this.isEditingTitle = false,
    this.isEditingDescription = false,
    required this.currentTitle,
    required this.currentDescription,
  });

  factory TaskDetailsState.initial(TaskEntity task) {
    return TaskDetailsState(
      task: task,
      isCompleted: task.isCompleted,
      subtasksStatus: List.from(task.subtasksStatus),
      currentTitle: task.title,
      currentDescription: task.description,
    );
  }

  TaskDetailsState copyWith({
    TaskEntity? task,
    bool? isCompleted,
    List<bool>? subtasksStatus,
    bool? isEditingTitle,
    bool? isEditingDescription,
    String? currentTitle,
    String? currentDescription,
  }) {
    return TaskDetailsState(
      task: task ?? this.task,
      isCompleted: isCompleted ?? this.isCompleted,
      subtasksStatus: subtasksStatus ?? this.subtasksStatus,
      isEditingTitle: isEditingTitle ?? this.isEditingTitle,
      isEditingDescription: isEditingDescription ?? this.isEditingDescription,
      currentTitle: currentTitle ?? this.currentTitle,
      currentDescription: currentDescription ?? this.currentDescription,
    );
  }

  bool get hasUnsavedChanges {
    return currentTitle.trim() != task.title ||
        currentDescription.trim() != task.description ||
        isCompleted != task.isCompleted ||
        !_listsEqual(subtasksStatus, task.subtasksStatus);
  }

  bool get isTaskDueToday {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDueDate = DateTime(
      task.dueDate.year,
      task.dueDate.month,
      task.dueDate.day,
    );
    return taskDueDate.isAtSameMomentAs(today);
  }

  bool get isTaskOverdue {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDueDate = DateTime(
      task.dueDate.year,
      task.dueDate.month,
      task.dueDate.day,
    );
    return taskDueDate.isBefore(today);
  }

  bool get isTaskUpcoming {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDueDate = DateTime(
      task.dueDate.year,
      task.dueDate.month,
      task.dueDate.day,
    );
    return taskDueDate.isAfter(today);
  }

  static bool _listsEqual(List<bool> a, List<bool> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  List<Object?> get props => [
        task,
        isCompleted,
        subtasksStatus,
        isEditingTitle,
        isEditingDescription,
        currentTitle,
        currentDescription,
      ];
}

// ==================== Cubit ====================

class TaskDetailsCubit extends Cubit<TaskDetailsState> {
  TaskDetailsCubit(TaskEntity task) : super(TaskDetailsState.initial(task));

  // Title editing
  void setEditingTitle(bool editing) {
    emit(state.copyWith(isEditingTitle: editing));
  }

  void updateTitle(String title) {
    emit(state.copyWith(currentTitle: title));
  }

  // Description editing
  void setEditingDescription(bool editing) {
    emit(state.copyWith(isEditingDescription: editing));
  }

  void updateDescription(String description) {
    emit(state.copyWith(currentDescription: description));
  }

  // Task completion
  void toggleTaskCompletion() {
    final newCompleted = !state.isCompleted;
    List<bool> newSubtasksStatus = List.from(state.subtasksStatus);

    // If marking complete and has subtasks, mark all subtasks complete
    if (newCompleted && state.task.subtasksEnabled && state.subtasksStatus.isNotEmpty) {
      newSubtasksStatus = List.filled(state.subtasksStatus.length, true);
    }

    emit(state.copyWith(
      isCompleted: newCompleted,
      subtasksStatus: newSubtasksStatus,
    ));
  }

  // Subtask operations
  void toggleSubtask(int index) {
    final newSubtasksStatus = List<bool>.from(state.subtasksStatus);
    final wasCompleted = newSubtasksStatus[index];
    newSubtasksStatus[index] = !newSubtasksStatus[index];

    bool newIsCompleted = state.isCompleted;

    if (wasCompleted) {
      // Unchecked a subtask - check if main task should be incomplete
      final anyIncomplete = newSubtasksStatus.any((status) => !status);
      if (anyIncomplete && state.isCompleted) {
        newIsCompleted = false;
      }
    } else {
      // Checked a subtask - check if all are complete
      final allCompleted = newSubtasksStatus.every((status) => status);
      if (allCompleted && !state.isCompleted) {
        newIsCompleted = true;
      }
    }

    emit(state.copyWith(
      subtasksStatus: newSubtasksStatus,
      isCompleted: newIsCompleted,
    ));
  }

  // Update task after successful save
  void updateTask(TaskEntity updatedTask) {
    emit(TaskDetailsState.initial(updatedTask));
  }

  // Create updated task entity for saving
  TaskEntity createUpdatedTask() {
    return TaskEntity(
      taskId: state.task.taskId,
      userId: state.task.userId,
      title: state.currentTitle.trim(),
      description: state.currentDescription.trim(),
      subtasksEnabled: state.task.subtasksEnabled,
      createdAt: state.task.createdAt,
      subtasks: state.task.subtasks,
      dueDate: state.task.dueDate,
      dueTime: state.task.dueTime,
      subtasksStatus: state.subtasksStatus,
      isCompleted: state.isCompleted,
    );
  }

  // Validation
  String? validateTitle() {
    if (state.currentTitle.trim().isEmpty) {
      return 'Please enter a task title';
    }
    return null;
  }
}