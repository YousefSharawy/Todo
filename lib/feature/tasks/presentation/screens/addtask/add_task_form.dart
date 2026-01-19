import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/services/speech_service.dart';
import 'package:todo/core/utils/ui_utils.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/created_time_section.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/date_time_picker_section.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/description_input_section.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/required_label.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/save_button.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/sub_tasks_section.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/title_input_section.dart';

import '../../cubit/add_task_form_cubit.dart';



class AddTaskForm extends StatefulWidget {
  const AddTaskForm({super.key});

  @override
  State<AddTaskForm> createState() => _AddTaskFormState();
}

class _AddTaskFormState extends State<AddTaskForm> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _speechService = SpeechService();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleSpeechResult(String field, String text) {
    if (field == 'title') {
      _titleController.text = text;
    } else {
      _descriptionController.text = text;
    }
  }

  Future<void> _startListening(String field) async {
    final cubit = context.read<AddTaskFormCubit>();
    
    final success = await _speechService.startListening(
      onResult: (text) => _handleSpeechResult(field, text),
      onError: (error) => UiUtils.showMessage('Error: $error'),
      onStatusChange: () {},
    );

    if (success) {
      cubit.setListeningField(field);
    } else {
      UiUtils.showMessage('Speech recognition not available');
    }
  }

  void _stopListening() {
    _speechService.stop();
    context.read<AddTaskFormCubit>().setListeningField(null);
  }

  void _saveTask() {
    final cubit = context.read<AddTaskFormCubit>();
    
    final validationError = cubit.validateForm(
      title: _titleController.text,
      description: _descriptionController.text,
    );

    if (validationError != null) {
      UiUtils.showMessage(validationError);
      return;
    }

    final task = cubit.createTaskEntity(
      title: _titleController.text,
      description: _descriptionController.text,
    );

    if (task != null) {
      context.read<TasksCubit>().createTask(task);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            
            // Title Section
            const RequiredLabel(label: 'Task Title'),
            SizedBox(height: 8.h),
            TitleInputSection(
              controller: _titleController,
              onMicTap: (isListening) {
                if (isListening) {
                  _stopListening();
                } else {
                  _startListening('title');
                }
              },
            ),
            
            SizedBox(height: 16.h),
            
            // Date Time Section
            const RequiredLabel(label: 'Due Date & Time'),
            SizedBox(height: 8.h),
            const DateTimePickerSection(),
            
            SizedBox(height: 16.h),
            
            // Created Time
            const CreatedTimeSection(),
            
            SizedBox(height: 16.h),
            
            // Description Section
            const RequiredLabel(label: 'Description'),
            SizedBox(height: 8.h),
            DescriptionInputSection(
              controller: _descriptionController,
              onMicTap: (isListening) {
                if (isListening) {
                  _stopListening();
                } else {
                  _startListening('description');
                }
              },
            ),
            
            SizedBox(height: 16.h),
            
            // Subtasks Section
            const SubtasksSection(),
            
            SizedBox(height: 32.h),
            
            // Save Button
            SaveButton(onPressed: _saveTask),
            
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}