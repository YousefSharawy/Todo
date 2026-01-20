import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

import '../presentation/cubit/calendar_cubit.dart';

class TasksHeader extends StatelessWidget {
  const TasksHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CalendarCubit, CalendarState, String>(
      selector: (state) => state.selectedDayText,
      builder: (context, selectedDayText) {
        return Text(
          'Tasks of $selectedDayText',
          style: TextStyle(
            fontSize: FontSizeManager.s18,
            fontWeight: FontWeightManager.semiBold,
            color: ColorManager.textTitle,
          ),
        );
      },
    );
  }
}
