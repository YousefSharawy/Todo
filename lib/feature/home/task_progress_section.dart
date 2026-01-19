import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/home/custom_task_progress_container.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

/// Task progress section with horizontal list
class TaskProgressSection extends StatelessWidget {
  final List<TaskEntity> progressTasks;
  final bool hasAnyTasks;

  const TaskProgressSection({
    super.key,
    required this.progressTasks,
    required this.hasAnyTasks,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Task Progress",
          style: TextStyle(
            fontSize: FontSizeManager.s16,
            fontWeight: FontWeightManager.bold,
            color: ColorManager.textTitle,
          ),
        ),
        SizedBox(height: 16.h),
        progressTasks.isEmpty
            ? _EmptyProgressState(hasAnyTasks: hasAnyTasks)
            : _ProgressList(tasks: progressTasks),
      ],
    );
  }
}

class _EmptyProgressState extends StatelessWidget {
  final bool hasAnyTasks;

  const _EmptyProgressState({required this.hasAnyTasks});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey("empty"),
      width: 343.w,
      height: 130.h,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.task_alt_rounded,
            size: 40.sp,
            color: ColorManager.or.withOpacity(0.6),
          ),
          SizedBox(height: 12.h),
          Text(
            hasAnyTasks
                ? "All tasks completed! 🎉"
                : "Add tasks to make progress",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: FontSizeManager.s18,
              color: ColorManager.or,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressList extends StatelessWidget {
  final List<TaskEntity> tasks;

  const _ProgressList({required this.tasks});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 343.w,
      height: 130.h,
      child: ListView.builder(
        itemCount: tasks.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          final task = tasks[index];
          return CustomTaskProgressContainer(
            taskTitle: task.title,
            taskDescribtion: task.description,
            totalSubTasks: task.subtasksEnabled ? task.subtasks.length : 1,
            completedSubTasks: task.subtasksEnabled
                ? task.subtasksStatus.where((status) => status).length
                : (task.isCompleted ? 1 : 0),
          );
        },
      ),
    );
  }
}