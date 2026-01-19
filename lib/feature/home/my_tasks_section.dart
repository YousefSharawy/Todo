import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/home/custom_tab_bar_view.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

/// My Tasks section with tab bar view
class MyTasksSection extends StatelessWidget {
  final List<TaskEntity> todayTasks;
  final List<TaskEntity> overdueTasks;
  final List<TaskEntity> upcomingTasks;
  final List<TaskEntity> completedTasks;

  const MyTasksSection({
    super.key,
    required this.todayTasks,
    required this.overdueTasks,
    required this.upcomingTasks,
    required this.completedTasks,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "My Task",
          style: TextStyle(
            fontSize: FontSizeManager.s18,
            fontWeight: FontWeightManager.semiBold,
            color: ColorManager.textTitle,
          ),
        ),
        SizedBox(height: 16.h),
        Expanded(
          child: CustomTabBarView(
            todayTasks: todayTasks,
            overdueTasks: overdueTasks,
            upcomingTasks: upcomingTasks,
            completedTasks: completedTasks,
          ),
        ),
      ],
    );
  }
}