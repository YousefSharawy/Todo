import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/tasks/presentation/cubit/task_details_cubit.dart';


/// Editable description section - only rebuilds when description editing state changes
class EditableDescriptionSection extends StatefulWidget {
  const EditableDescriptionSection({super.key});

  @override
  State<EditableDescriptionSection> createState() =>
      _EditableDescriptionSectionState();
}

class _EditableDescriptionSectionState
    extends State<EditableDescriptionSection> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final state = context.read<TaskDetailsCubit>().state;
    _controller = TextEditingController(text: state.currentDescription);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDescriptionChanged(String value) {
    context.read<TaskDetailsCubit>().updateDescription(value);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
      buildWhen: (previous, current) =>
          previous.isEditingDescription != current.isEditingDescription,
      builder: (context, state) {
        final cubit = context.read<TaskDetailsCubit>();

        if (state.isEditingDescription) {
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
        maxLines: 4,
        onChanged: _onDescriptionChanged,
        style: TextStyle(
          fontSize: FontSizeManager.s14,
          fontWeight: FontWeightManager.regular,
          color: ColorManager.subTitleText,
        ),
        decoration: InputDecoration(
          hintText: 'Enter task description',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.all(16.w),
          suffixIcon: IconButton(
            icon: const Icon(Icons.check, color: Colors.green),
            onPressed: () => cubit.setEditingDescription(false),
          ),
        ),
      ),
    );
  }

  Widget _buildDisplayView(TaskDetailsState state, TaskDetailsCubit cubit) {
    return InkWell(
      onTap: () => cubit.setEditingDescription(true),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                state.currentDescription.isNotEmpty
                    ? state.currentDescription
                    : 'No description',
                style: TextStyle(
                  fontSize: FontSizeManager.s14,
                  fontWeight: FontWeightManager.regular,
                  color: state.currentDescription.isNotEmpty
                      ? ColorManager.subTitleText
                      : ColorManager.grayCool800.withOpacity(0.5),
                  height: 1.5,
                ),
              ),
            ),
            Icon(
              Icons.edit_outlined,
              color: ColorManager.grayCool800.withOpacity(0.5),
              size: 18.sp,
            ),
          ],
        ),
      ),
    );
  }
}