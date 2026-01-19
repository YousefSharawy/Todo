import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: ColorManager.haldDivider,
            thickness: 1,
          ),
        ),
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 12.0.w),
          child: Text(
            "OR",
            style: TextStyle(
              color: ColorManager.or,
              fontSize: FontSizeManager.s14,
              fontWeight: FontWeightManager.regular,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: ColorManager.haldDivider,
            thickness: 1,
          ),
        ),
      ],
    );
  }
}