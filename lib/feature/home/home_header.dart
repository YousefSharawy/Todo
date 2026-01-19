import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/core/resources/assets_manager.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

/// Home screen header with user info and notification
class HomeHeader extends StatelessWidget {
  final int tasksDueTodayCount;

  const HomeHeader({
    super.key,
    required this.tasksDueTodayCount,
  });

  String get _userName {
    return Supabase.instance.client.auth.currentUser
            ?.userMetadata?['name'] ??
        Supabase.instance.client.auth.currentUser?.email?.split('@').first ??
        "User";
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Avatar
        CircleAvatar(
          backgroundColor: ColorManager.white,
          radius: 24.r,
          child: SizedBox(
            height: 48.h,
            width: 48.w,
            child: Image(
              fit: BoxFit.fill,
              image: AssetImage(AssetsManager.avatar),
            ),
          ),
        ),
        
        SizedBox(width: 16.w),
        
        // User info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _userName,
                style: TextStyle(
                  fontSize: FontSizeManager.s18,
                  fontWeight: FontWeightManager.semiBold,
                  color: ColorManager.textTitle,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                "$tasksDueTodayCount ${tasksDueTodayCount == 1 ? 'task' : 'tasks'} due today",
                style: TextStyle(
                  fontSize: FontSizeManager.s14,
                  fontWeight: FontWeightManager.regular,
                  color: ColorManager.subTitleText,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        
        // Notification button
        const _NotificationButton(),
      ],
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.w,
      height: 40.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: ColorManager.lightGray,
          width: 3,
        ),
        color: ColorManager.white,
        image: DecorationImage(
          image: AssetImage(AssetsManager.notificationIcon),
        ),
      ),
    );
  }
}