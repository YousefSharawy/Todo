import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/utils/ui_utils.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import 'package:todo/feature/tasks/presentation/cubit/task_details_cubit.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_states.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/custom_app_bar.dart';
import 'package:todo/feature/tasks/presentation/screens/edittask/delete_confirmation_dialoge.dart';
import 'package:todo/feature/tasks/presentation/screens/edittask/task_details_body.dart';
import 'package:todo/feature/tasks/presentation/screens/edittask/unsaved_chenges_dialoge.dart';



/// Refactored TaskDetailsScreen - Now mostly stateless
/// Uses TaskDetailsCubit for local state management
class TaskDetailsScreen extends StatelessWidget {
  final TaskEntity task;

  const TaskDetailsScreen({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskDetailsCubit(task),
      child: _TaskDetailsView(initialTask: task),
    );
  }
}

class _TaskDetailsView extends StatelessWidget {
  final TaskEntity initialTask;

  const _TaskDetailsView({required this.initialTask});

  void _handleBackPress(BuildContext context) {
    final detailsCubit = context.read<TaskDetailsCubit>();
    
    if (detailsCubit.state.hasUnsavedChanges) {
      showDialog(
        context: context,
        builder: (ctx) => UnsavedChangesDialog(
          onDiscard: () {
            Navigator.of(ctx).pop();
            Navigator.of(context).pop();
          },
          onSave: () {
            Navigator.of(ctx).pop();
            _saveChanges(context);
          },
        ),
      );
    } else {
      Navigator.of(context).pop();
    }
  }

  void _showDeleteConfirmation(BuildContext context) {
    final task = context.read<TaskDetailsCubit>().state.task;
    
    showDialog(
      context: context,
      builder: (ctx) => DeleteConfirmationDialog(
        onCancel: () => Navigator.of(ctx).pop(),
        onDelete: () {
          Navigator.of(ctx).pop();
          if (task.taskId != null) {
            context.read<TasksCubit>().removeTask(task.taskId!);
          }
        },
      ),
    );
  }

  void _saveChanges(BuildContext context) {
    final detailsCubit = context.read<TaskDetailsCubit>();
    
    final validationError = detailsCubit.validateTitle();
    if (validationError != null) {
      UiUtils.showMessage(validationError);
      return;
    }

    final updatedTask = detailsCubit.createUpdatedTask();
    context.read<TasksCubit>().editTask(updatedTask);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TasksCubit, TasksStates>(
      listener: (context, state) {
        if (state is UpdateTaskSuccess) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage('Task updated successfully!');
          context.read<TaskDetailsCubit>().updateTask(state.task);
          Navigator.of(context).pop();
        } else if (state is TasksError) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage(state.message);
        } else if (state is UpdateTaskLoading) {
          UiUtils.showLoading(context);
        } else if (state is DeleteTaskSuccess) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage('Task deleted successfully!');
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: ColorManager.background,
        appBar: CustomAppBar(
          title: 'Task Details',
          onBackPressed: () => _handleBackPress(context),
          showDeleteButton: true,
          onDeletePressed: () => _showDeleteConfirmation(context),
        ),
        body: TaskDetailsBody(
          onSave: () => _saveChanges(context),
        ),
      ),
    );
  }
}