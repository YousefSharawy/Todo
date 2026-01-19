import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class CreatedTimeSection extends StatelessWidget {
  const CreatedTimeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final hour = now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour);
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';

    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,

        borderRadius: BorderRadius.all(Radius.circular(10.r)),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(
            Icons.add_circle_outline,
            color: ColorManager.grayCool800,
            size: 20,
          ),
           SizedBox(width: 8.w),
          Text(
            'Created at $hour:$minute $period',
            style: TextStyle(
              color: ColorManager.subTitleText,
              fontSize: FontSizeManager.s14,
            ),
          ),
        ],
      ),
    );
  }
}