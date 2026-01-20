import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';

/// Divider between task items with left indent
class TaskDivider extends StatelessWidget {
  final double leftIndent;

  const TaskDivider({
    super.key,
    this.leftIndent = 17,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: leftIndent.w),
      child: Divider(
        color: ColorManager.lightLightGray,
        thickness: 1,
        height: 21.h,
      ),
    );
  }
}
