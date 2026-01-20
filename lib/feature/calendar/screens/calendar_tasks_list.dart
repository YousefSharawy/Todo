import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/feature/calendar/presentation/cubit/calendar_cubit.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

import '../../tasks/presentation/screens/edittask/task_details_screens.dart';
import 'empty_tasks_state.dart';
import 'task_divider.dart';
import 'task_item_row.dart';

/// Calendar Tasks List - Shows tasks for selected day
class CalendarTasksList extends StatelessWidget {
  const CalendarTasksList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CalendarCubit, CalendarState, List<TaskEntity>>(
      selector: (state) => state.tasksForSelectedDay,
      builder: (context, tasks) {
        if (tasks.isEmpty) {
          return const EmptyTasksState();
        }

        return ListView.separated(
          itemCount: tasks.length,
          separatorBuilder: (_, __) => const TaskDivider(),
          itemBuilder: (context, index) => TaskItemRow(
            task: tasks[index],
            onTap: () => _navigateToDetails(context, tasks[index]),
          ),
        );
      },
    );
  }

  void _navigateToDetails(BuildContext context, TaskEntity task) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TaskDetailsScreen(task: task)),
    );
  }
}
