import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/tasks/presentation/cubit/task_details_cubit.dart';


/// Editable title section - only rebuilds when title editing state changes
class EditableTitleSection extends StatefulWidget {
  const EditableTitleSection({super.key});

  @override
  State<EditableTitleSection> createState() => _EditableTitleSectionState();
}

class _EditableTitleSectionState extends State<EditableTitleSection> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final state = context.read<TaskDetailsCubit>().state;
    _controller = TextEditingController(text: state.currentTitle);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTitleChanged(String value) {
    context.read<TaskDetailsCubit>().updateTitle(value);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
      buildWhen: (previous, current) =>
          previous.isEditingTitle != current.isEditingTitle ||
          previous.isCompleted != current.isCompleted,
      builder: (context, state) {
        final cubit = context.read<TaskDetailsCubit>();

        if (state.isEditingTitle) {
          return _buildEditingView(cubit);
        }

        return _buildDisplayView(state, cubit);
      },
    );
  }

  Widget _buildEditingView(TaskDetailsCubit cubit) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: _controller,
        autofocus: true,
        onChanged: _onTitleChanged,
        style: TextStyle(
          fontSize: FontSizeManager.s18,
          fontWeight: FontWeightManager.bold,
          color: ColorManager.textTitle,
        ),
        decoration: InputDecoration(
          hintText: 'Enter task title',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.all(16.w),
          suffixIcon: IconButton(
            icon: const Icon(Icons.check, color: Colors.green),
            onPressed: () => cubit.setEditingTitle(false),
          ),
        ),
        onSubmitted: (_) => cubit.setEditingTitle(false),
      ),
    );
  }

  Widget _buildDisplayView(TaskDetailsState state, TaskDetailsCubit cubit) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            state.currentTitle,
            style: TextStyle(
              fontSize: FontSizeManager.s20,
              fontWeight: FontWeightManager.bold,
              color: ColorManager.textTitle,
              decoration: state.isCompleted
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
        ),
        InkWell(
          onTap: () => cubit.setEditingTitle(true),
          child: Icon(
            Icons.edit_outlined,
            color: ColorManager.grayCool800,
            size: 22.sp,
          ),
        ),
      ],
    );
  }
}