import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/feature/tasks/presentation/cubit/add_task_form_cubit.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/date_time_selection.dart';


/// Date and time picker section - only rebuilds when date/time changes
class DateTimePickerSection extends StatelessWidget {
  const DateTimePickerSection({super.key});

  Future<void> _selectDate(BuildContext context) async {
    final cubit = context.read<AddTaskFormCubit>();
    final currentDate = cubit.state.selectedDate;

    final date = await showDatePicker(
      context: context,
      initialDate: currentDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.purple,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            dialogTheme: const DialogThemeData(
              backgroundColor: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      cubit.setDate(date);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final cubit = context.read<AddTaskFormCubit>();
    final currentTime = cubit.state.selectedTime;

    final time = await showTimePicker(
      context: context,
      initialTime: currentTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.purple,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            dialogTheme: const DialogThemeData(
              backgroundColor: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (time != null) {
      cubit.setTime(time);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddTaskFormCubit, AddTaskFormState>(
      buildWhen: (previous, current) =>
          previous.selectedDate != current.selectedDate ||
          previous.selectedTime != current.selectedTime,
      builder: (context, state) {
        return DateTimeSection(
          date: state.selectedDate,
          time: state.selectedTime,
          onDateTap: () => _selectDate(context),
          onTimeTap: () => _selectTime(context),
        );
      },
    );
  }
}