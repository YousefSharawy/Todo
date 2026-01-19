import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/tasks/presentation/cubit/task_details_cubit.dart';

import 'task_details_body.dart';

class SubtasksListSection extends StatelessWidget {
  const SubtasksListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
      buildWhen: (previous, current) =>
          previous.subtasksStatus != current.subtasksStatus ||
          previous.task.subtasksEnabled != current.task.subtasksEnabled,
      builder: (context, state) {
        if (!state.task.subtasksEnabled || state.task.subtasks.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionLabel(label: 'Stages of Task'),
            SizedBox(height: 16.h),
            ...List.generate(
              state.task.subtasks.length,
              (index) => _SubtaskItem(
                index: index,
                title: state.task.subtasks[index],
                isCompleted: state.subtasksStatus.length > index
                    ? state.subtasksStatus[index]
                    : false,
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Individual subtask item - extracted for better performance
class _SubtaskItem extends StatelessWidget {
  final int index;
  final String title;
  final bool isCompleted;

  const _SubtaskItem({
    required this.index,
    required this.title,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.read<TaskDetailsCubit>().toggleSubtask(index),
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                _buildCheckCircle(isCompleted),
                SizedBox(width: 16.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: FontSizeManager.s14,
                      fontWeight: FontWeightManager.medium,
                      color: ColorManager.textTitle,
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationColor: ColorManager.grayCool800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckCircle(bool isCompleted) {
    return Container(
      width: 28.w,
      height: 28.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted ? const Color(0xFF7C4DFF) : Colors.transparent,
        border: Border.all(
          color: isCompleted
              ? const Color(0xFF7C4DFF)
              : ColorManager.grayCool800.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: isCompleted
          ? Icon(Icons.check, color: Colors.white, size: 16.sp)
          : null,
    );
  }
}