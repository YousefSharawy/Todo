import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/font_manager.dart';

import '../../cubit/task_details_cubit.dart';

class StatusBadge extends StatelessWidget {
  final TaskDetailsState state;

  const StatusBadge({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    String text;

    if (state.isCompleted) {
      bgColor = Colors.green.withOpacity(0.1);
      textColor = Colors.green;
      text = 'Completed';
    } else if (state.isTaskOverdue) {
      bgColor = Colors.red.withOpacity(0.1);
      textColor = Colors.red;
      text = 'Overdue';
    } else if (state.isTaskUpcoming) {
      bgColor = Colors.blue.withOpacity(0.1);
      textColor = Colors.blue;
      text = 'Upcoming';
    } else {
      bgColor = const Color(0xFFE8F5E9);
      textColor = const Color(0xFF4CAF50);
      text = 'Today';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: FontSizeManager.s12,
          fontWeight: FontWeightManager.semiBold,
          color: textColor,
        ),
      ),
    );
  }
}