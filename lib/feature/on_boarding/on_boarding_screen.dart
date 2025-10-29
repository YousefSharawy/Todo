import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:todo/core/resources/assets_manager.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/core/widgets/custom_elevated_button.dart';
import 'package:todo/core/widgets/or_divider.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Image.asset(AssetsManager.outlinedDoneIcon),
                  SizedBox(width: 12.w),
                  Text(
                    "To Doist",
                    style: TextStyle(
                      fontSize: FontSizeManager.s18,
                      fontWeight: FontWeightManager.semiBold,
                      color: ColorManager.textTitle,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Image.asset(
                fit: BoxFit.fill,
                AssetsManager.onBoardingImage,
                height: 320.h,
                width: 310.w,
              ),
              SizedBox(height: 30.h),
              Text(
                "Achieve More,",
                style: TextStyle(
                  fontSize: FontSizeManager.s28,
                  fontWeight: FontWeightManager.bold,
                  color: ColorManager.textTitle,
                ),
              ),
              Text(
                "Stress less",
                style: TextStyle(
                  fontSize: FontSizeManager.s28,
                  fontWeight: FontWeightManager.bold,
                  color: ColorManager.textTitle,
                ),
              ),
              SizedBox(height: 18.h),
              Text(
                "Welcome! Start organizing your daily",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: FontSizeManager.s15,
                  fontWeight: FontWeightManager.regular,
                  color: ColorManager.subTitleText,
                ),
              ),
              Text(
                "tasks and never miss a deadline again.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: FontSizeManager.s15,
                  fontWeight: FontWeightManager.regular,
                  color: ColorManager.subTitleText,
                ),
              ),
              SizedBox(height: 25.h),
              CustomElevatedButton(
                text: "Continue with Google",
                backgroundColor: ColorManager.white,
                textColor: ColorManager.textTitle,
                icon: AssetsManager.googleIcon,
                onPressed: () {},
              ),
              SizedBox(height: 10.h),
              OrDivider(),
              SizedBox(height: 10.h),
              CustomElevatedButton(
                backgroundColor: ColorManager.primary,
                textColor: ColorManager.white,
                text: "Get Started",
                onPressed: () {
                  Navigator.of(context).pushNamed(Routes.register);
                },
              ),
              SizedBox(height: 9.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(
                      fontSize: FontSizeManager.s13,
                      fontWeight: FontWeightManager.bold,
                      color: ColorManager.textTitle,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushNamed(Routes.login);
                    },
                    child: Text(
                      "  Log in",
                      style: TextStyle(
                        fontSize: FontSizeManager.s13,
                        fontWeight: FontWeightManager.bold,
                        color: ColorManager.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
