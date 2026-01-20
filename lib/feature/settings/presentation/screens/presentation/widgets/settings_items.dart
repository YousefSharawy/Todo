import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';

// ============================================
// SECTION HEADER
// ============================================

class SettingsSectionHeader extends StatelessWidget {
  final String title;

  const SettingsSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 24.h, bottom: 8.h),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: ColorManager.grayCool800.withOpacity(0.6),
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

// ============================================
// SETTINGS ICON
// ============================================

class SettingsIcon extends StatelessWidget {
  final IconData icon;
  final Color? color;

  const SettingsIcon({super.key, required this.icon, this.color});

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? const Color(0xFF7C4DFF);

    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: effectiveColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Icon(
        icon,
        color: effectiveColor,
        size: 22.sp,
      ),
    );
  }
}

// ============================================
// TOGGLE ITEM
// ============================================

class SettingsToggleItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? iconColor;

  const SettingsToggleItem({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        leading: SettingsIcon(icon: icon, color: iconColor),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
            color: ColorManager.textTitle,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: ColorManager.grayCool800.withOpacity(0.7),
                ),
              )
            : null,
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF7C4DFF),
        ),
      ),
    );
  }
}

// ============================================
// NAVIGATION ITEM
// ============================================

class SettingsNavItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback onTap;
  final Color? iconColor;
  final bool showLoading;

  const SettingsNavItem({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    required this.onTap,
    this.iconColor,
    this.showLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        leading: SettingsIcon(icon: icon, color: iconColor),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
            color: ColorManager.textTitle,
          ),
        ),
        trailing: showLoading
            ? SizedBox(
                width: 20.w,
                height: 20.w,
                child: const CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (value != null)
                    Text(
                      value!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorManager.grayCool800.withOpacity(0.7),
                      ),
                    ),
                  SizedBox(width: 8.w),
                  Icon(
                    Icons.chevron_right,
                    color: ColorManager.grayCool800.withOpacity(0.5),
                    size: 24.sp,
                  ),
                ],
              ),
        onTap: showLoading ? null : onTap,
      ),
    );
  }
}

// ============================================
// ACTION ITEM (Logout, Delete, etc.)
// ============================================

class SettingsActionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool showLoading;

  const SettingsActionItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
    this.showLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? Colors.red : const Color(0xFF7C4DFF);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        leading: SettingsIcon(icon: icon, color: color),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
        trailing: showLoading
            ? SizedBox(
                width: 20.w,
                height: 20.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: color,
                ),
              )
            : null,
        onTap: showLoading ? null : onTap,
      ),
    );
  }
}
