import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

import '../presentation/cubit/calendar_cubit.dart';

class DaysStrip extends StatefulWidget {
  const DaysStrip({super.key});

  @override
  State<DaysStrip> createState() => _DaysStripState();
}

class _DaysStripState extends State<DaysStrip> {
  final ScrollController _scrollController = ScrollController();
  static const double _itemWidth = 56.0;
  static const double _itemSpacing = 8.0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSelectedDay(int selectedDayIndex, int totalDays) {
    if (!_scrollController.hasClients) return;
    
    // Calculate scroll position to center the selected day
    final screenWidth = MediaQuery.of(context).size.width;
    final itemTotalWidth = _itemWidth + _itemSpacing;
    final targetOffset = (selectedDayIndex * itemTotalWidth) - 
        (screenWidth / 2) + (_itemWidth / 2) + 20; // 20 is padding
    
    final maxScroll = _scrollController.position.maxScrollExtent;
    final clampedOffset = targetOffset.clamp(0.0, maxScroll);
    
    _scrollController.animateTo(
      clampedOffset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalendarCubit, CalendarState>(
      buildWhen: (prev, curr) =>
          prev.selectedMonth != curr.selectedMonth ||
          prev.selectedDay != curr.selectedDay ||
          prev.allTasks != curr.allTasks,
      builder: (context, state) {
        final days = state.daysInMonth;
        final selectedDayIndex = state.selectedDay.day - 1;
        
        // Auto-scroll to selected day after build
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToSelectedDay(selectedDayIndex, days.length);
        });

        return SizedBox(
          height: 85.h,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: days.length,
            itemBuilder: (context, index) {
              final day = days[index];
              final isSelected = day.day == state.selectedDay.day &&
                  day.month == state.selectedDay.month;
              final isToday = _isToday(day);
              final taskCount = state.getTaskCountForDay(day);

              return Padding(
                padding: EdgeInsets.only(right: _itemSpacing.w),
                child: _DayItem(
                  day: day,
                  isSelected: isSelected,
                  isToday: isToday,
                  taskCount: taskCount,
                  onTap: () => context.read<CalendarCubit>().selectDay(day),
                ),
              );
            },
          ),
        );
      },
    );
  }

  bool _isToday(DateTime day) {
    final now = DateTime.now();
    return day.year == now.year && day.month == now.month && day.day == now.day;
  }
}

/// Individual Day Item
class _DayItem extends StatelessWidget {
  final DateTime day;
  final bool isSelected;
  final bool isToday;
  final int taskCount;
  final VoidCallback onTap;

  const _DayItem({
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.taskCount,
    required this.onTap,
  });

  static const _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    // Get day name (weekday is 1-7, Monday is 1)
    final dayName = _dayNames[day.weekday - 1];
    
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Day name
          Text(
            dayName,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeightManager.medium,
              color: isSelected 
                  ? const Color(0xFF7C4DFF) 
                  : ColorManager.grayCool800,
            ),
          ),
          SizedBox(height: 8.h),
          
          // Day number circle
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected 
                  ? const Color(0xFF7C4DFF) 
                  : ColorManager.white,
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF7C4DFF)
                    : isToday
                        ? const Color(0xFF7C4DFF).withOpacity(0.5)
                        : ColorManager.lightLightGray,
                width: isToday && !isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFF7C4DFF).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Day number
                Text(
                  day.day.toString(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeightManager.semiBold,
                    color: isSelected 
                        ? ColorManager.white 
                        : ColorManager.textTitle,
                  ),
                ),
                
                // Task count indicator
                if (taskCount > 0 && !isSelected)
                  Positioned(
                    bottom: 4.h,
                    child: Container(
                      width: 6.w,
                      height: 6.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF7C4DFF),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
