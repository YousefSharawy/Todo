import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/tasks/data/models/sub_task_item_model.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/sub_task_item.dart';

class SubtasksList extends StatelessWidget {
  final List<SubtaskItem> subtasks;
  final VoidCallback onAdd;
  final Function(int) onRemove;
  final Function(int) onToggle;

  const SubtasksList({
    required this.subtasks,
    required this.onAdd,
    required this.onRemove,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.all(Radius.circular(10.r)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Stages of Task',
                style: TextStyle(color: ColorManager.subTitleText, fontSize: FontSizeManager.s14),
              ),
              TextButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Stage'),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          if (subtasks.isEmpty)
            Center(
              child: Text(
                'No stages added yet',
                style: TextStyle(color: Colors.grey.shade400),
              ),
            )
          else
            ...subtasks.asMap().entries.map(
              (entry) => SubtaskItemC(
                controller: entry.value.controller,
                isCompleted: entry.value.isCompleted,
                onToggle: () => onToggle(entry.key),
                onRemove: () => onRemove(entry.key),
              ),
            ),
        ],
      ),
    );
  }
}
