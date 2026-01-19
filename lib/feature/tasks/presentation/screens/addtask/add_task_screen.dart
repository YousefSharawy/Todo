import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/core/utils/ui_utils.dart';
import 'package:todo/feature/tasks/presentation/cubit/add_task_form_cubit.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_states.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/add_task_form.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/custom_app_bar.dart';


/// Refactored AddTaskScreen - Now mostly stateless
/// Uses AddTaskCubit for form state management
class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddTaskFormCubit(),
      child: BlocListener<TasksCubit, TasksStates>(
        listener: (context, state) {
          if (state is AddTaskSuccess) {
            UiUtils.hideLoading(context);
            UiUtils.showMessage('Task created successfully!');
            Navigator.pop(context, state.task);
          } else if (state is TasksError) {
            UiUtils.hideLoading(context);
            UiUtils.showMessage(state.message);
          } else if (state is AddTaskLoading) {
            UiUtils.showLoading(context);
          }
        },
        child: Scaffold(
          backgroundColor: ColorManager.background,
          appBar: CustomAppBar(
            title: 'Add New Task',
            onBackPressed: () => Navigator.pop(context),
          ),
          body: const AddTaskForm(),
        ),
      ),
    );
  }
}