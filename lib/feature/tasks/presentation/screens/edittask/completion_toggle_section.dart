import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/tasks/presentation/cubit/task_details_cubit.dart';


/// Completion toggle section - only rebuilds when completion state changes
class CompletionToggleSection extends StatelessWidget {
  const CompletionToggleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
      buildWhen: (previous, current) =>
          previous.isCompleted != current.isCompleted,
      builder: (context, state) {
        final cubit = context.read<TaskDetailsCubit>();
        final hasSubtasks =
            state.task.subtasksEnabled && state.task.subtasks.isNotEmpty;

        String label;
        if (!hasSubtasks) {
          label = state.isCompleted
              ? 'Task Completed ✓'
              : 'Tap to Mark as Completed';
        } else {
          label = state.isCompleted ? 'Task Completed' : 'Mark as Completed';
        }

        return InkWell(
          onTap: cubit.toggleTaskCompletion,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: state.isCompleted
                  ? Colors.green.withOpacity(0.1)
                  : ColorManager.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: state.isCompleted
                    ? Colors.green
                    : ColorManager.lightLightGray,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                _buildCheckCircle(state.isCompleted),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: FontSizeManager.s14,
                          fontWeight: FontWeightManager.medium,
                          color: state.isCompleted
                              ? Colors.green
                              : ColorManager.textTitle,
                        ),
                      ),
                      if (!hasSubtasks) ...[
                        SizedBox(height: 4.h),
                        Text(
                          'This task has no subtasks',
                          style: TextStyle(
                            fontSize: FontSizeManager.s12,
                            fontWeight: FontWeightManager.regular,
                            color: ColorManager.grayCool800.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Icon(
                  state.isCompleted
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color:
                      state.isCompleted ? Colors.green : ColorManager.grayCool800,
                  size: 28.sp,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCheckCircle(bool isCompleted) {
    return Container(
      width: 28.w,
      height: 28.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted ? Colors.green : Colors.transparent,
        border: Border.all(
          color: isCompleted
              ? Colors.green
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