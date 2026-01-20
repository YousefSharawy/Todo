import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class CustomTaskStatusContainer extends StatelessWidget {
  const CustomTaskStatusContainer({this.isCompleted = false, super.key});
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 95.w,
      height: 34.h,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(25.r),
        color: ColorManager.green.withAlpha(30),
      ),
      child: Center(
        child: Text(
          isCompleted ? "Completed" : "In Progress",
          style: TextStyle(
            fontSize: FontSizeManager.s12,
            fontWeight: FontWeightManager.medium,
            color: ColorManager.green,
          ),
        ),
      ),
    );
  }
}
