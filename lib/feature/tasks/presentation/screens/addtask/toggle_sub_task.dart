import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class SubtasksToggle extends StatelessWidget {
  final bool enabled;
  final ValueChanged<bool> onChanged;

  const SubtasksToggle({required this.enabled, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,

        borderRadius: BorderRadius.all(Radius.circular(10.r)),
      ),
      padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: SwitchListTile(
        activeThumbColor: ColorManager.primary,
        contentPadding: EdgeInsets.zero,
        inactiveThumbColor: ColorManager.black,
        inactiveTrackColor: ColorManager.transparent,
        splashRadius: 10,
        title: Text(
          'Enable Stages of Task',
          style: TextStyle(color: ColorManager.grayCool800, fontSize: FontSizeManager.s15),
        ),
        value: enabled,
        onChanged: onChanged,
      ),
    );
  }
}
