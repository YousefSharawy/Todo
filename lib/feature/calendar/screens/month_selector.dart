import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

import '../presentation/cubit/calendar_cubit.dart';

class MonthSelector extends StatelessWidget {
  const MonthSelector({super.key});

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  @override
  Widget build(BuildContext context) {
    // Only rebuild when month changes
    return BlocSelector<CalendarCubit, CalendarState, String>(
      selector: (state) => state.monthName,
      builder: (context, monthName) {
        return GestureDetector(
          onTap: () => _showMonthPicker(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                monthName,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeightManager.bold,
                  color: ColorManager.textTitle,
                ),
              ),
              SizedBox(width: 11.w),
              Icon(
                Icons.keyboard_arrow_down,
                color: ColorManager.textTitle,
                size: 28.sp,
              ),
            ],
          ),
        );
      },
    );
  }

  void _showMonthPicker(BuildContext context) {
    final calendarCubit = context.read<CalendarCubit>();
    final currentMonth = calendarCubit.state.selectedMonth.month;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _MonthPickerSheet(
        selectedMonth: currentMonth,
        onMonthSelected: (month) {
          calendarCubit.selectMonth(month);
          Navigator.pop(ctx);
        },
      ),
    );
  }
}

/// Month Picker Bottom Sheet
class _MonthPickerSheet extends StatelessWidget {
  final int selectedMonth;
  final ValueChanged<int> onMonthSelected;

  const _MonthPickerSheet({
    required this.selectedMonth,
    required this.onMonthSelected,
  });

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  @override
  Widget build(BuildContext context) {
    final currentYear = DateTime.now().year;
    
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
              'Select Month ($currentYear)',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeightManager.semiBold,
                color: ColorManager.textTitle,
              ),
            ),
          ),
          
          // Months Grid
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12.h,
                crossAxisSpacing: 12.w,
                childAspectRatio: 2.5,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                final month = index + 1;
                final isSelected = month == selectedMonth;
                final isCurrentMonth = month == DateTime.now().month;
                
                return GestureDetector(
                  onTap: () => onMonthSelected(month),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected 
                          ?  ColorManager.primary 
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: isCurrentMonth && !isSelected
                            ? const Color(0xFF7C4DFF)
                            : ColorManager.lightLightGray,
                        width: isCurrentMonth && !isSelected ? 2 : 1,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _months[index].substring(0, 3),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeightManager.medium,
                        color: isSelected 
                            ? ColorManager.white 
                            : ColorManager.textTitle,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}
