import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/utils/ui_utils.dart';
import 'package:todo/feature/home/home_header.dart';
import 'package:todo/feature/home/my_tasks_section.dart';
import 'package:todo/feature/home/task_progress_section.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_states.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _initializeTasks();
  //   Supabase.instance.client.auth.onAuthStateChange.listen((event) async {
  // if (event.event == AuthChangeEvent.signedIn) {
  //   await FirebaseMessaging.instance.requestPermission();
  //   final fcmToken = await FirebaseMessaging.instance.getToken();
  //   print(fcmToken);
  }
// });

  // }

  void _initializeTasks() {
    final userId = Supabase.instance.client.auth.currentUser?.id ?? '';
    final tasksCubit = context.read<TasksCubit>();

    if (userId.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        tasksCubit.initializeTasks(userId);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: EdgeInsets.only(top: 55.h),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0.w),
        child: BlocConsumer<TasksCubit, TasksStates>(
          buildWhen: _shouldRebuild,
          listener: _handleStateChanges,
          builder: (context, state) {
            final allTasks = _getTasksFromState(context, state);
            final filteredTasks = TasksFilter.filterTasks(allTasks);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                HomeHeader(
                  tasksDueTodayCount: filteredTasks.tasksDueToday.length,
                ),
                
                SizedBox(height: 36.h),
                
                // Task Progress Section
                TaskProgressSection(
                  progressTasks: [
                    ...filteredTasks.todayIncomplete,
                    ...filteredTasks.overdue,
                  ],
                  hasAnyTasks: allTasks.isNotEmpty,
                ),
                
                SizedBox(height: 28.h),
                
                // My Tasks Section with Tab Bar
                Expanded(
                  child: MyTasksSection(
                    todayTasks: filteredTasks.todayIncomplete,
                    overdueTasks: filteredTasks.overdue,
                    upcomingTasks: filteredTasks.upcoming,
                    completedTasks: filteredTasks.completed,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  bool _shouldRebuild(TasksStates previous, TasksStates current) {
    return current is GetAllTasksSuccess ||
        current is AddTaskSuccess ||
        current is UpdateTaskSuccess ||
        current is DeleteTaskSuccess ||
        current is TasksLoading ||
        current is TasksError;
  }

  void _handleStateChanges(BuildContext context, TasksStates state) {
    if (state is GetAllTasksSuccess) {
      UiUtils.hideLoading(context);
    } else if (state is TasksLoading) {
      UiUtils.showLoading(context);
    } else if (state is TasksError) {
      UiUtils.hideLoading(context);
      UiUtils.showMessage(state.message);
    } else if (state is AddTaskSuccess) {
      UiUtils.hideLoading(context);
    } else if (state is UpdateTaskSuccess) {
      UiUtils.hideLoading(context);
    } else if (state is DeleteTaskSuccess) {
      UiUtils.hideLoading(context);
    }
  }

  List<TaskEntity> _getTasksFromState(BuildContext context, TasksStates state) {
    if (state is GetAllTasksSuccess) {
      return state.tasks;
    }
    return context.read<TasksCubit>().cachedTasks;
  }
}

/// Helper class for filtering tasks
class TasksFilter {
  final List<TaskEntity> tasksDueToday;
  final List<TaskEntity> todayIncomplete;
  final List<TaskEntity> overdue;
  final List<TaskEntity> upcoming;
  final List<TaskEntity> completed;

  TasksFilter({
    required this.tasksDueToday,
    required this.todayIncomplete,
    required this.overdue,
    required this.upcoming,
    required this.completed,
  });

  static TasksFilter filterTasks(List<TaskEntity> tasks) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return TasksFilter(
      tasksDueToday: tasks.where((task) {
        final taskDueDate = DateTime(
          task.dueDate.year,
          task.dueDate.month,
          task.dueDate.day,
        );
        return taskDueDate.isAtSameMomentAs(today);
      }).toList(),
      todayIncomplete: tasks.where((task) {
        final taskDueDate = DateTime(
          task.dueDate.year,
          task.dueDate.month,
          task.dueDate.day,
        );
        return taskDueDate.isAtSameMomentAs(today) && !task.isCompleted;
      }).toList(),
      overdue: tasks.where((task) {
        final taskDueDate = DateTime(
          task.dueDate.year,
          task.dueDate.month,
          task.dueDate.day,
        );
        return taskDueDate.isBefore(today) && !task.isCompleted;
      }).toList(),
      upcoming: tasks.where((task) {
        final taskDueDate = DateTime(
          task.dueDate.year,
          task.dueDate.month,
          task.dueDate.day,
        );
        return taskDueDate.isAfter(today) && !task.isCompleted;
      }).toList(),
      completed: tasks.where((task) => task.isCompleted).toList(),
    );
  }
}