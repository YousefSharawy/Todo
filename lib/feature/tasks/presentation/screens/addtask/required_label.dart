import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

/// Reusable required field label widget
class RequiredLabel extends StatelessWidget {
  final String label;

  const RequiredLabel({
    super.key,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: FontSizeManager.s12,
            fontWeight: FontWeightManager.medium,
            color: ColorManager.subTitleText,
          ),
        ),
        SizedBox(width: 4.w),
        Text(
          '*',
          style: TextStyle(
            fontSize: FontSizeManager.s12,
            fontWeight: FontWeightManager.bold,
            color: Colors.red,
          ),
        ),
      ],
    );
  }
}