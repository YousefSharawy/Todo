import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';

class CutomFloatingActionButton extends StatelessWidget {
  const CutomFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56.w,
      height: 56.h,
      decoration: BoxDecoration(
        color: ColorManager.black,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.add, color: ColorManager.white, size: 24),
    );
  }
}
