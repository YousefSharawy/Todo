import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

import 'task_card.dart';
import 'task_card_colors.dart';
import 'task_time_column.dart';

/// Task item row with time column on left and card on right
class TaskItemRow extends StatelessWidget {
  final TaskEntity task;
  final VoidCallback? onTap;

  const TaskItemRow({
    super.key,
    required this.task,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorIndex = TaskCardColors.getColorIndex(task.taskId, task.title);

    return Row(
      children: [
        TaskTimeColumn(dueTime: task.dueTime),
        SizedBox(width: 20.w),

        // Task Card
        Expanded(
          child: TaskCard(
            title: task.title,
            description: task.description,
            dueTime: task.dueTime,
            colorIndex: colorIndex,
            onTap: onTap,
          ),
        ),
      ],
    );
  }
}
