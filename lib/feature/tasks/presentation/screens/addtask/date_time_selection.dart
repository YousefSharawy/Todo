import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class DateTimeSection extends StatelessWidget {
  final DateTime? date;
  final TimeOfDay? time;
  final VoidCallback onDateTap;
  final VoidCallback onTimeTap;

  const DateTimeSection({
    super.key,
    required this.date,
    required this.time,
    required this.onDateTap,
    required this.onTimeTap,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select Date';
    
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _formatTime(TimeOfDay? time) {
    if (time == null) return 'Select Time';
    
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final bool hasDate = date != null;
    final bool hasTime = time != null;

    return Row(
      children: [
        // Date Picker
        Expanded(
          child: InkWell(
            onTap: onDateTap,
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: ColorManager.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: hasDate 
                      ? ColorManager.lightLightGray 
                      : Colors.red.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    color: hasDate 
                        ? ColorManager.grayCool800 
                        : Colors.red.withOpacity(0.5),
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      _formatDate(date),
                      style: TextStyle(
                        fontSize: FontSizeManager.s12,
                        fontWeight: FontWeightManager.medium,
                        color: hasDate 
                            ? ColorManager.textTitle 
                            : ColorManager.grayCool800.withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        
        SizedBox(width: 12.w),
        
        // Time Picker
        Expanded(
          child: InkWell(
            onTap: onTimeTap,
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: ColorManager.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: hasTime 
                      ? ColorManager.lightLightGray 
                      : Colors.red.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.access_time_outlined,
                    color: hasTime 
                        ? ColorManager.grayCool800 
                        : Colors.red.withOpacity(0.5),
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      _formatTime(time),
                      style: TextStyle(
                        fontSize: FontSizeManager.s12,
                        fontWeight: FontWeightManager.medium,
                        color: hasTime 
                            ? ColorManager.textTitle 
                            : ColorManager.grayCool800.withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}