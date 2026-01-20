import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';

/// Bottom sheet for selecting reminder time
class ReminderTimePicker extends StatelessWidget {
  final String currentValue;
  final ValueChanged<String> onSelected;

  const ReminderTimePicker({
    super.key,
    required this.currentValue,
    required this.onSelected,
  });

  static const List<String> options = [
    'At time of event',
    '5 min before',
    '10 min before',
    '15 min before',
    '30 min before',
    '1 hour before',
    '2 hours before',
  ];

  static Future<void> show(
    BuildContext context, {
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => ReminderTimePicker(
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
              'Default Reminder',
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
