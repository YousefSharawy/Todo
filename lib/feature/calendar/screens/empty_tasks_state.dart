import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

/// Empty state when no tasks for selected day
class EmptyTasksState extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const EmptyTasksState({
    super.key,
    this.title = 'No tasks for this day',
    this.subtitle = 'Tap + to add a new task',
    this.icon = Icons.event_available,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80.sp,
            color: ColorManager.lightGray,
          ),
          SizedBox(height: 16.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeightManager.medium,
              color: ColorManager.grayCool800,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 14.sp,
              color: ColorManager.grayCool800.withOpacity(0.7),
            ),
          ),
          SizedBox(height: 60.h), // Space for FAB
        ],
      ),
    );
  }
}
