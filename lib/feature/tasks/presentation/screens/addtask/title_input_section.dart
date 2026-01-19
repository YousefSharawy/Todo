import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/feature/tasks/presentation/cubit/add_task_form_cubit.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/task_title_section.dart';


class TitleInputSection extends StatelessWidget {
  final TextEditingController controller;
  final void Function(bool isListening) onMicTap;

  const TitleInputSection({
    super.key,
    required this.controller,
    required this.onMicTap,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AddTaskFormCubit, AddTaskFormState, bool>(
      selector: (state) => state.listeningField == 'title',
      builder: (context, isListening) {
        return TaskTitleSection(
          controller: controller,
          isListening: isListening,
          onMicTap: () => onMicTap(isListening),
        );
      },
    );
  }
}