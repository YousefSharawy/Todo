import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/home/custom_task_status_container.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import 'package:todo/feature/tasks/presentation/screens/edittask/task_details_screens.dart';

class CustomTaskContainer extends StatelessWidget {
  const CustomTaskContainer({
    required this.task,
    this.onTaskUpdated,
    super.key,
  });

  final TaskEntity task;
  final VoidCallback? onTaskUpdated;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => TaskDetailsScreen(task: task),
          ),
        ).then((_) {
          // Called when returning from TaskDetailsScreen
          // No need to check result - tasks auto-refresh via BlocConsumer
          if (onTaskUpdated != null) {
            onTaskUpdated!();
          }
        });
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16.w),
        width: 342.w,
        height: 144.h,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: ColorManager.black.withAlpha(20),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 0),
            ),
          ],
          borderRadius: BorderRadius.circular(16.r),
          color: ColorManager.white,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      task.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: FontSizeManager.s14,
                        fontWeight: FontWeightManager.semiBold,
                        color: ColorManager.textTitle,
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.edit_outlined,
                    size: 16.sp,
                    color: ColorManager.grayCool800.withOpacity(0.5),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                task.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: FontSizeManager.s12,
                  fontWeight: FontWeightManager.regular,
                  color: ColorManager.subTitleText,
                ),
              ),
              SizedBox(height: 12.h),
              Divider(color: ColorManager.fullDividerColor),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Icon(
                    Icons.access_time_outlined,
                    size: 18.sp,
                    color: ColorManager.grayCool800,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    task.dueTime,
                    style: TextStyle(
                      fontSize: FontSizeManager.s12,
                      fontWeight: FontWeightManager.medium,
                      color: ColorManager.grayCool800,
                    ),
                  ),
                  if (task.subtasksEnabled && task.subtasks.isNotEmpty) ...[
                    SizedBox(width: 16.w),
                    Icon(
                      Icons.checklist,
                      size: 16.sp,
                      color: ColorManager.grayCool800,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '${task.subtasksStatus.where((s) => s).length}/${task.subtasks.length}',
                      style: TextStyle(
                        fontSize: FontSizeManager.s12,
                        fontWeight: FontWeightManager.medium,
                        color: ColorManager.grayCool800,
                      ),
                    ),
                  ],
                  const Spacer(),
                  CustomTaskStatusContainer(isCompleted: task.isCompleted),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}