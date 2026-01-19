import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class CustomTaskProgressContainer extends StatelessWidget {
  const CustomTaskProgressContainer({
    super.key,
    required this.taskTitle,
    required this.taskDescribtion,
     this.totalSubTasks =1,
     this.completedSubTasks=0,
  });
  final String taskTitle;
  final String taskDescribtion;
  final int totalSubTasks;
  final int completedSubTasks;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5.w),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.all(Radius.circular(16.r)),
      ),
      width: 343.w,
      height: 128.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Text(
              taskTitle,
              style: TextStyle(
                fontSize: FontSizeManager.s16,
                fontWeight: FontWeightManager.semiBold,
                color: ColorManager.textTitle,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              taskDescribtion,
              style: TextStyle(
                fontSize: FontSizeManager.s12,
                fontWeight: FontWeightManager.regular,
                color: ColorManager.subTitleText,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              " $completedSubTasks of $totalSubTasks",
              style: TextStyle(
                fontSize: FontSizeManager.s12,
                fontWeight: FontWeightManager.medium,
                color: ColorManager.textTitle,
              ),
            ),
            SizedBox(height: 17.h),
            LinearPercentIndicator(
              backgroundColor: ColorManager.lightGray,
              lineHeight: 7.h,
              progressColor: ColorManager.primary,
              animation: true,
              barRadius: Radius.circular(25.r),
              percent: completedSubTasks / totalSubTasks,
              animationDuration: 1200,
              // color: ColorManager.primary,
              // minHeight: 7.h,
              // borderRadius: BorderRadius.circular(25.r),
            ),
          ],
        ),
      ),
    );
  }
}
