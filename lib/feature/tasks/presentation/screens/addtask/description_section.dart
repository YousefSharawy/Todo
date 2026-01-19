import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/floating_mic_button.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/listining_indicator.dart';

class DescriptionSection extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isListening;
  final bool showMic;
  final VoidCallback onMicTap;

  const DescriptionSection({
    required this.controller,
    required this.focusNode,
    required this.isListening,
    required this.showMic,
    required this.onMicTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
 decoration: BoxDecoration(
        color: ColorManager.white,

        borderRadius: BorderRadius.all(Radius.circular(10.r)),
      ),      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Descriptions', style: TextStyle(color: ColorManager.subTitleText, fontSize: FontSizeManager.s14)),
           SizedBox(height: 8.h),
          Stack(
            children: [
              TextField(
                controller: controller,
                focusNode: focusNode,
                maxLines: 4,
                style:  TextStyle(fontSize: FontSizeManager.s15,color: ColorManager.textTitle),
                decoration: const InputDecoration(
                  hintText: 'Enter task description...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                right: showMic ? 0 : -60,
                bottom: 0,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: showMic ? 1.0 : 0.0,
                  child: FloatingMicButton(isListening: isListening, onTap: onMicTap),
                ),
              ),
            ],
          ),
          if (isListening) ListeningIndicator(message: 'Listening... Tap the button to stop'),
        ],
      ),
    );
  }
}
