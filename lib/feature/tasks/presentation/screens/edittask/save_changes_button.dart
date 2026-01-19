import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/tasks/presentation/cubit/task_details_cubit.dart';


/// Save changes button - only shows when there are unsaved changes
class SaveChangesButton extends StatelessWidget {
  final VoidCallback onSave;

  const SaveChangesButton({
    super.key,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<TaskDetailsCubit, TaskDetailsState, bool>(
      selector: (state) => state.hasUnsavedChanges,
      builder: (context, hasChanges) {
        if (!hasChanges) {
          return const SizedBox.shrink();
        }

        return Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 52.h,
              child: ElevatedButton(
                onPressed: onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7C4DFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Save Changes',
                  style: TextStyle(
                    fontSize: FontSizeManager.s16,
                    fontWeight: FontWeightManager.semiBold,
                    color: ColorManager.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        );
      },
    );
  }
}