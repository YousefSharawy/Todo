import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/feature/tasks/presentation/cubit/add_task_form_cubit.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/sub_task_list.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/toggle_sub_task.dart';


/// Subtasks section with toggle and list - only rebuilds when subtasks change
class SubtasksSection extends StatelessWidget {
  const SubtasksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddTaskFormCubit, AddTaskFormState>(
      buildWhen: (previous, current) =>
          previous.subtasksEnabled != current.subtasksEnabled ||
          previous.subtasks != current.subtasks,
      builder: (context, state) {
        final cubit = context.read<AddTaskFormCubit>();

        return Column(
          children: [
            SubtasksToggle(
              enabled: state.subtasksEnabled,
              onChanged: cubit.toggleSubtasks,
            ),
            if (state.subtasksEnabled) ...[
              SizedBox(height: 16.h),
              SubtasksList(
                subtasks: state.subtasks,
                onAdd: cubit.addSubtask,
                onRemove: cubit.removeSubtask,
                onToggle: cubit.toggleSubtaskCompletion,
              ),
            ],
          ],
        );
      },
    );
  }
}