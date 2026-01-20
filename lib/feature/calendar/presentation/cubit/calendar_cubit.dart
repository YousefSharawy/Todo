import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

// ============================================
// STATE
// ============================================

class CalendarState extends Equatable {
  final DateTime selectedMonth;
  final DateTime selectedDay;
  final List<TaskEntity> allTasks;

  const CalendarState({
    required this.selectedMonth,
    required this.selectedDay,
    this.allTasks = const [],
  });

  factory CalendarState.initial() {
    final now = DateTime.now();
    return CalendarState(
      selectedMonth: DateTime(now.year, now.month, 1),
      selectedDay: now,
    );
  }

  List<TaskEntity> get tasksForSelectedDay {
    final filtered = allTasks.where((task) {
      return task.dueDate.year == selectedDay.year &&
          task.dueDate.month == selectedDay.month &&
          task.dueDate.day == selectedDay.day;
    }).toList();

    filtered.sort((a, b) => a.dueTime.compareTo(b.dueTime));
    return filtered;
  }

  int getTaskCountForDay(DateTime day) {
    return allTasks.where((task) {
      return task.dueDate.year == day.year &&
          task.dueDate.month == day.month &&
          task.dueDate.day == day.day;
    }).length;
  }

  List<DateTime> get daysInMonth {
    final firstDay = DateTime(selectedMonth.year, selectedMonth.month, 1);
    final lastDay = DateTime(selectedMonth.year, selectedMonth.month + 1, 0);
    
    return List.generate(
      lastDay.day,
      (index) => DateTime(selectedMonth.year, selectedMonth.month, index + 1),
    );
  }

  int get currentYear => DateTime.now().year;

  bool get isSelectedDayToday {
    final now = DateTime.now();
    return selectedDay.year == now.year &&
        selectedDay.month == now.month &&
        selectedDay.day == now.day;
  }

  String get monthName {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[selectedMonth.month - 1];
  }

  String get selectedDayText {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${selectedDay.day} ${months[selectedDay.month - 1]}';
  }

  // ============ Copy With ============

  CalendarState copyWith({
    DateTime? selectedMonth,
    DateTime? selectedDay,
    List<TaskEntity>? allTasks,
  }) {
    return CalendarState(
      selectedMonth: selectedMonth ?? this.selectedMonth,
      selectedDay: selectedDay ?? this.selectedDay,
      allTasks: allTasks ?? this.allTasks,
    );
  }

  @override
  List<Object?> get props => [selectedMonth, selectedDay, allTasks];
}

// ============================================
// CUBIT
// ============================================

class CalendarCubit extends Cubit<CalendarState> {
  CalendarCubit() : super(CalendarState.initial());

  /// Update tasks from TasksCubit
  void updateTasks(List<TaskEntity> tasks) {
    emit(state.copyWith(allTasks: tasks));
  }

  /// Select a month (within current year only)
  void selectMonth(int month) {
    final now = DateTime.now();
    final newMonth = DateTime(now.year, month, 1);
    
    // Determine which day to select
    DateTime newSelectedDay;
    if (month == now.month) {
      // Current month - select today
      newSelectedDay = now;
    } else {
      // Other month - select day 1
      newSelectedDay = newMonth;
    }

    emit(state.copyWith(
      selectedMonth: newMonth,
      selectedDay: newSelectedDay,
    ));
  }

  /// Select a specific day
  void selectDay(DateTime day) {
    emit(state.copyWith(selectedDay: day));
  }

  /// Navigate to today
  void goToToday() {
    final now = DateTime.now();
    emit(state.copyWith(
      selectedMonth: DateTime(now.year, now.month, 1),
      selectedDay: now,
    ));
  }

  void previousMonth() {
    if (state.selectedMonth.month > 1) {
      selectMonth(state.selectedMonth.month - 1);
    }
  }

  void nextMonth() {
    if (state.selectedMonth.month < 12) {
      selectMonth(state.selectedMonth.month + 1);
    }
  }
}
