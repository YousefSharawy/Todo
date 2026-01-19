import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/resources/color_manager.dart';

class NavBarItem extends StatelessWidget {
  NavBarItem({
    super.key,
    required this.iconPath,
    required this.index,
    required this.isSelected,
    required this.onTap,
  });
  final String iconPath;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.all(isSelected ? 12.w : 8.w),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorManager.primary.withOpacity(0.1)
              : ColorManager.transparent,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.075 : 1,
              duration: Duration(milliseconds: 300),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  isSelected ? ColorManager.primary : ColorManager.subTitleText,
                  BlendMode.srcIn,
                ),
                child: Image.asset(
                  iconPath,
                  width: 20.w,
                  height: 20.h,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 4.h),
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              height: 3.h,
              decoration: BoxDecoration(
                color: ColorManager.primary,
                borderRadius: BorderRadius.circular(2.r),
              ),
              width: isSelected ? 20.w : 0,
            ),
          ],
        ),
      ),
    );
  }
}
