import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';

// ============================================
// BASE PICKER BOTTOM SHEET
// ============================================

class SettingsPickerSheet extends StatelessWidget {
  final String title;
  final List<String> options;
  final String currentValue;
  final ValueChanged<String> onSelected;

  const SettingsPickerSheet({
    super.key,
    required this.title,
    required this.options,
    required this.currentValue,
    required this.onSelected,
  });

  static Future<void> show(
    BuildContext context, {
    required String title,
    required List<String> options,
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => SettingsPickerSheet(
        title: title,
        options: options,
        currentValue: currentValue,
        onSelected: (value) {
          onSelected(value);
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: EdgeInsets.only(top: 12.h),
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: ColorManager.lightGray,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),

          // Title
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: ColorManager.textTitle,
              ),
            ),
          ),

          // Options
          ...options.map((option) => _OptionItem(
                title: option,
                isSelected: option == currentValue,
                onTap: () => onSelected(option),
              )),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}

class _OptionItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _OptionItem({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected
                      ? const Color(0xFF7C4DFF)
                      : ColorManager.textTitle,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: const Color(0xFF7C4DFF),
                size: 22.sp,
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// REMINDER TIME PICKER
// ============================================

class ReminderTimePicker {
  static const List<String> options = [
    'At time of event',
    '5 min before',
    '10 min before',
    '15 min before',
    '30 min before',
    '1 hour before',
    '2 hours before',
    '1 day before',
  ];

  static Future<void> show(
    BuildContext context, {
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    return SettingsPickerSheet.show(
      context,
      title: 'Default Reminder',
      options: options,
      currentValue: currentValue,
      onSelected: onSelected,
    );
  }
}

// ============================================
// START OF WEEK PICKER
// ============================================

class StartOfWeekPicker {
  static const List<String> options = [
    'Sunday',
    'Monday',
    'Saturday',
  ];

  static Future<void> show(
    BuildContext context, {
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    return SettingsPickerSheet.show(
      context,
      title: 'Start of Week',
      options: options,
      currentValue: currentValue,
      onSelected: onSelected,
    );
  }
}

// ============================================
// AUTO DELETE PICKER
// ============================================

class AutoDeletePicker {
  static const List<String> options = [
    'Never',
    'After 1 day',
    'After 3 days',
    'After 1 week',
    'After 1 month',
  ];

  static Future<void> show(
    BuildContext context, {
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    return SettingsPickerSheet.show(
      context,
      title: 'Auto-delete Completed Tasks',
      options: options,
      currentValue: currentValue,
      onSelected: onSelected,
    );
  }
}
