import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

import 'time_parser.dart';

/// Time column displayed on the left of task card
class TaskTimeColumn extends StatelessWidget {
  final String dueTime;
  final double width;

  const TaskTimeColumn({
    super.key,
    required this.dueTime,
    this.width = 60,
  });

  @override
  Widget build(BuildContext context) {
    final timeInfo = TimeParser.parse(dueTime);

    return Column(
      
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          timeInfo.time,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeightManager.medium,
            color: ColorManager.textTitle,
          ),
        ),
        Text(
          timeInfo.period,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeightManager.medium,
            color: ColorManager.textTitle,
          ),
        ),
      ],
    );
  }
}
