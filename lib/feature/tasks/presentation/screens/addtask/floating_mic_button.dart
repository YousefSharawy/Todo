import 'package:flutter/material.dart';
import 'package:todo/core/resources/color_manager.dart';

class FloatingMicButton extends StatelessWidget {
  final bool isListening;
  final VoidCallback onTap;

  const FloatingMicButton({required this.isListening, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isListening ? Colors.red : ColorManager.primary,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: (isListening ? Colors.red : ColorManager.primary).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Icon(
              isListening ? Icons.stop : Icons.mic,
              color: ColorManager.white,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}