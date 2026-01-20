import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

import 'task_card_colors.dart';
import 'time_parser.dart';

/// Task Card with colored background and left border
class TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final String dueTime;
  final int colorIndex;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.title,
    required this.description,
    required this.dueTime,
    required this.colorIndex,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = TaskCardColors.getBackground(colorIndex);
    final borderColor = TaskCardColors.getBorder(colorIndex);
    final timeRange = TimeParser.parse(dueTime).formattedRange;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20.r),
          border: Border(
            left: BorderSide(
              color: borderColor,
              width: 4.w,
            ),
          ),
        ),
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            _TaskTitle(title: title),
            SizedBox(height: 6.h),

            // Description
            _TaskDescription(description: description),
            SizedBox(height: 10.h),

            // Time Range
            _TaskTimeRange(timeRange: timeRange),
          ],
        ),
      ),
    );
  }
}

/// Task title text
class _TaskTitle extends StatelessWidget {
  final String title;

  const _TaskTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeightManager.semiBold,
        color: ColorManager.textTitle,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// Task description text
class _TaskDescription extends StatelessWidget {
  final String description;

  const _TaskDescription({required this.description});

  @override
  Widget build(BuildContext context) {
    return Text(
      description.isNotEmpty ? description : 'No description',
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeightManager.regular,
        color: ColorManager.subTitleText,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// Task time range text
class _TaskTimeRange extends StatelessWidget {
  final String timeRange;

  const _TaskTimeRange({required this.timeRange});

  @override
  Widget build(BuildContext context) {
    return Text(
      timeRange,
      style: TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeightManager.medium,
        color: ColorManager.textTitle,
      ),
    );
  }
}
