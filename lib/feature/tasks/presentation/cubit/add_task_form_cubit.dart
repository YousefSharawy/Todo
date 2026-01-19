import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/feature/tasks/data/models/sub_task_item_model.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

// ==================== States ====================

class AddTaskFormState extends Equatable {
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;
  final bool subtasksEnabled;
  final List<SubtaskItem> subtasks;
  final String? listeningField;
  final bool isListening;

  const AddTaskFormState({
    this.selectedDate,
    this.selectedTime,
    this.subtasksEnabled = false,
    this.subtasks = const [],
    this.listeningField,
    this.isListening = false,
  });

  AddTaskFormState copyWith({
    DateTime? selectedDate,
    TimeOfDay? selectedTime,
    bool? subtasksEnabled,
    List<SubtaskItem>? subtasks,
    String? listeningField,
    bool? isListening,
    bool clearListeningField = false,
  }) {
    return AddTaskFormState(
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      subtasksEnabled: subtasksEnabled ?? this.subtasksEnabled,
      subtasks: subtasks ?? this.subtasks,
      listeningField: clearListeningField ? null : (listeningField ?? this.listeningField),
      isListening: isListening ?? this.isListening,
    );
  }

  @override
  List<Object?> get props => [
        selectedDate,
        selectedTime,
        subtasksEnabled,
        subtasks,
        listeningField,
        isListening,
      ];
}

// ==================== Cubit ====================

class AddTaskFormCubit extends Cubit<AddTaskFormState> {
  AddTaskFormCubit() : super(const AddTaskFormState());

  // Date & Time
  void setDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }

  void setTime(TimeOfDay time) {
    emit(state.copyWith(selectedTime: time));
  }

  // Subtasks
  void toggleSubtasks(bool enabled) {
    if (!enabled) {
      // Clear subtasks when disabled
      for (var subtask in state.subtasks) {
        subtask.controller.dispose();
      }
      emit(state.copyWith(subtasksEnabled: false, subtasks: []));
    } else {
      emit(state.copyWith(subtasksEnabled: true));
    }
  }

  void addSubtask() {
    final newSubtasks = List<SubtaskItem>.from(state.subtasks)..add(SubtaskItem());
    emit(state.copyWith(subtasks: newSubtasks));
  }

  void removeSubtask(int index) {
    final subtasks = List<SubtaskItem>.from(state.subtasks);
    subtasks[index].controller.dispose();
    subtasks.removeAt(index);
    emit(state.copyWith(subtasks: subtasks));
  }

  void toggleSubtaskCompletion(int index) {
    final subtasks = List<SubtaskItem>.from(state.subtasks);
    subtasks[index].isCompleted = !subtasks[index].isCompleted;
    emit(state.copyWith(subtasks: subtasks));
  }

  // Speech Recognition
  void setListeningField(String? field) {
    emit(state.copyWith(
      listeningField: field,
      isListening: field != null,
      clearListeningField: field == null,
    ));
  }

  // Validation
  String? validateForm({
    required String title,
    required String description,
  }) {
    if (title.trim().isEmpty) {
      return 'Please enter a task title';
    }
    if (description.trim().isEmpty) {
      return 'Please enter a task description';
    }
    if (state.selectedDate == null) {
      return 'Please select a due date';
    }
    if (state.selectedTime == null) {
      return 'Please select a due time';
    }
    if (state.subtasksEnabled) {
      if (state.subtasks.isEmpty) {
        return 'Please add at least one subtask or disable subtasks';
      }
      for (int i = 0; i < state.subtasks.length; i++) {
        if (state.subtasks[i].controller.text.trim().isEmpty) {
          return 'Please enter a title for subtask ${i + 1}';
        }
      }
    }
    return null;
  }

  // Create Task Entity
  TaskEntity? createTaskEntity({
    required String title,
    required String description,
  }) {
    final validationError = validateForm(title: title, description: description);
    if (validationError != null) return null;

    final userId = Supabase.instance.client.auth.currentUser?.id ?? '';

    return TaskEntity(
      taskId: null,
      userId: userId,
      title: title.trim(),
      description: description.trim(),
      subtasksEnabled: state.subtasksEnabled,
      createdAt: DateTime.now(),
      subtasks: state.subtasks.map((s) => s.controller.text.trim()).toList(),
      dueDate: state.selectedDate!,
      dueTime:
          '${state.selectedTime!.hour.toString().padLeft(2, '0')}:${state.selectedTime!.minute.toString().padLeft(2, '0')}',
      subtasksStatus: state.subtasks.map((s) => s.isCompleted).toList(),
    );
  }

  @override
  Future<void> close() {
    for (var subtask in state.subtasks) {
      subtask.controller.dispose();
    }
    return super.close();
  }
}