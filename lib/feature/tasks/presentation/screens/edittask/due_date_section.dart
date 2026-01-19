import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/tasks/presentation/cubit/task_details_cubit.dart';

import 'status_badge.dart';

/// Due date display section - only rebuilds when completion status changes
class DueDateSection extends StatelessWidget {
  const DueDateSection({super.key});

  String _formatDate(DateTime date, String time) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    String formattedTime = time;
    if (time.isNotEmpty && time != '00:00') {
      final parts = time.split(':');
      if (parts.length == 2) {
        int hour = int.tryParse(parts[0]) ?? 0;
        int minute = int.tryParse(parts[1]) ?? 0;
        String period = hour >= 12 ? 'PM' : 'AM';
        hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
        formattedTime =
            '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
      }
    }

    return '$formattedTime, ${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
      buildWhen: (previous, current) =>
          previous.isCompleted != current.isCompleted,
      builder: (context, state) {
        final isOverdue = state.isTaskOverdue && !state.isCompleted;

        return Row(
          children: [
            Icon(
              Icons.access_time_outlined,
              color: isOverdue ? Colors.red : ColorManager.grayCool800,
              size: 20.sp,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                _formatDate(state.task.dueDate, state.task.dueTime),
                style: TextStyle(
                  fontSize: FontSizeManager.s14,
                  fontWeight: FontWeightManager.medium,
                  color: isOverdue ? Colors.red : ColorManager.textTitle,
                ),
              ),
            ),
            StatusBadge(state: state),
          ],
        );
      },
    );
  }
}