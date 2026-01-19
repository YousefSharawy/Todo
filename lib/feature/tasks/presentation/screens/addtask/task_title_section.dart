import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class TaskTitleSection extends StatelessWidget {
  final TextEditingController controller;
  final bool isListening;
  final VoidCallback onMicTap;

  const TaskTitleSection({
    required this.controller,
    required this.isListening,
    required this.onMicTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,

        borderRadius: BorderRadius.all(Radius.circular(10.r)),
      ),
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Task Title',
                style: TextStyle(
                  color: ColorManager.subTitleText,
                  fontSize: FontSizeManager.s15,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          TextField(
            controller: controller,
            style: TextStyle(
              fontSize: FontSizeManager.s20,
              fontWeight: FontWeightManager.medium,
              color: ColorManager.textTitle,
            ),
            decoration: const InputDecoration(
              hintText: 'Enter task title',
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}
