import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/feature/calendar/presentation/cubit/calendar_cubit.dart';
import 'package:todo/feature/calendar/screens/calendar_tasks_list.dart';
import 'package:todo/feature/calendar/screens/days_strip.dart';
import 'package:todo/feature/calendar/screens/month_selector.dart';
import 'package:todo/feature/calendar/screens/tasks_header.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_states.dart';

/// Calendar Screen - Shows tasks by date with month/day selection
/// Fully stateless - uses BLoC for all state management
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CalendarCubit()..updateTasks(context.read<TasksCubit>().cachedTasks),
      child: const _CalendarContent(),
    );
  }
}

/// Calendar content - Stateless widget
class _CalendarContent extends StatelessWidget {
  const _CalendarContent();

  @override
  Widget build(BuildContext context) {
    return BlocListener<TasksCubit, TasksStates>(
      listener: (context, state) {
        if (state is GetAllTasksSuccess ||
            state is AddTaskSuccess ||
            state is UpdateTaskSuccess ||
            state is DeleteTaskSuccess) {
          context.read<CalendarCubit>().updateTasks(
            context.read<TasksCubit>().cachedTasks,
          );
        }
      },
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Month Selector
              const MonthSelector(),

              SizedBox(height: 21.h),

              const DaysStrip(),

              SizedBox(height: 33.h),

              // Tasks Header
              const TasksHeader(),

              SizedBox(height: 19.h),

              // Tasks List
              const Expanded(child: CalendarTasksList()),
            ],
          ),
        ),
      ),
    );
  }
}
