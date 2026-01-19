import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';

class SubtaskItemC extends StatelessWidget {
  final TextEditingController controller;
  final bool isCompleted;
  final VoidCallback onToggle;
  final VoidCallback onRemove;

  const SubtaskItemC({
    required this.controller,
    required this.isCompleted,
    required this.onToggle,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  EdgeInsets.only(bottom: 12.h),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ColorManager.lightGray,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 28.w,
              height: 28.h,
              decoration: BoxDecoration(
                color: isCompleted ? ColorManager.primary : ColorManager.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted ? ColorManager.primary : ColorManager.or,
                  width: 2.w,
                ),
              ),
              child: isCompleted ?  Icon(Icons.check, color: ColorManager.white, size: 16) : null,
            ),
          ),
           SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Enter stage name',
                border: InputBorder.none,
                hintStyle: TextStyle(color: ColorManager.black),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.close, color: ColorManager.black, size: 20),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}
