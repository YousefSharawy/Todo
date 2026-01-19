import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

/// Reusable custom app bar with back button
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;
  final bool showDeleteButton;
  final VoidCallback? onDeletePressed;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onBackPressed,
    this.actions,
    this.showDeleteButton = false,
    this.onDeletePressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 70.w,
      backgroundColor: ColorManager.transparent,
      elevation: 0,
      leading: IconButton(
        icon: Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: ColorManager.lightLightGray,
              width: 1.5,
            ),
          ),
          child: Icon(Icons.arrow_back, color: ColorManager.black, size: 20.sp),
        ),
        onPressed: onBackPressed ?? () => Navigator.pop(context),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: ColorManager.textTitle,
          fontSize: FontSizeManager.s16,
          fontWeight: FontWeightManager.medium,
        ),
      ),
      centerTitle: true,
      actions: [
        if (showDeleteButton)
          IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.red, size: 24.sp),
            onPressed: onDeletePressed,
          ),
        if (actions != null) ...actions!,
        SizedBox(width: 8.w),
      ],
    );
  }
}