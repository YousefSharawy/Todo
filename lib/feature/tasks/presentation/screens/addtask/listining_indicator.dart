import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class ListeningIndicator extends StatelessWidget {
  final String? message;

  const ListeningIndicator({this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: message != null ?  EdgeInsets.only(top: 8.h) :  EdgeInsets.only(right: 8.w),
      child: Row(
        children: [
          Container(
            width: 8.w,
            height: 8.h,
            decoration:  BoxDecoration(color: ColorManager.primary, shape: BoxShape.circle),
          ),
           SizedBox(width: message != null ? 6.w : 4.w),
          Text(
            message ?? 'Listening...',
            style: TextStyle(
              color: ColorManager.primary,
              fontSize: FontSizeManager.s12,
              fontStyle: message != null ? FontStyle.italic : null,
            ),
          ),
        ],
      ),
    );
  }
}
