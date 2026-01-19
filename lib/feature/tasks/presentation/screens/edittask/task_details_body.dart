import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/feature/tasks/presentation/screens/edittask/due_date_section.dart';
import 'package:todo/feature/tasks/presentation/screens/edittask/sub_task_list_section.dart';

import 'editable_title_section.dart';
import 'editable_description_section.dart';
import 'completion_toggle_section.dart';
import 'save_changes_button.dart';

/// Main body content for task details screen
class TaskDetailsBody extends StatelessWidget {
  final VoidCallback onSave;

  const TaskDetailsBody({
    super.key,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24.h),

            // Title Section
            const SectionLabel(label: 'Task Title'),
            SizedBox(height: 8.h),
            const EditableTitleSection(),

            SizedBox(height: 24.h),

            // Due Date Section
            const SectionLabel(label: 'Due Date'),
            SizedBox(height: 12.h),
            const DueDateSection(),

            SizedBox(height: 24.h),

            // Description Section
            const SectionLabel(label: 'Descriptions'),
            SizedBox(height: 8.h),
            const EditableDescriptionSection(),

            SizedBox(height: 24.h),

            // Completion Toggle
            const CompletionToggleSection(),

            SizedBox(height: 24.h),

            // Subtasks List (if enabled)
            const SubtasksListSection(),

            SizedBox(height: 32.h),

            // Save Button (only shows if there are changes)
            SaveChangesButton(onSave: onSave),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}

/// Section label widget
class SectionLabel extends StatelessWidget {
  final String label;

  const SectionLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF6B7C93),
      ),
    );
  }
}