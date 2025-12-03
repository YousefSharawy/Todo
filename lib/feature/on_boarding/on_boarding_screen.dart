import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/assets_manager.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/core/utils/ui_utils.dart';
import 'package:todo/core/widgets/custom_elevated_button.dart';
import 'package:todo/core/widgets/or_divider.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_states.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.0.w),
          child: BlocListener<AuthCubit, AuthStates>(
            listener: (_, state) {
              if (state is GoogleLoginSuccess) {
                UiUtils.hideLoading(context);
                UiUtils.showMessage("Login Successful");
                Navigator.of(context).pushNamed(Routes.quote);
              } else if (state is GoogleLoginError) {
                UiUtils.hideLoading(context);
                UiUtils.showMessage(state.message);
              } else if (state is GoogleLoginLoading) {
                UiUtils.showLoading(context);
              }
            },
            child: SingleChildScrollView(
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
                  Container(
                    height: 320.h,
                    width: 3100.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      border: Border.all(width: 0),
                      image: DecorationImage(
                        image: AssetImage(AssetsManager.onBoardingImage),
                        fit: BoxFit.cover,
                      ),
                    ),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: CustomElevatedButton(
                          text: "Continue with Google",
                          backgroundColor: ColorManager.white,
                          textColor: ColorManager.textTitle,
                          icon: Image.asset(
                            AssetsManager.googleIcon,
                            width: 15.w,
                            height: 15.h,
                          ),
                          onPressed: () {
                            onContinueWithGooglePressed(context);
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  OrDivider(),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: CustomElevatedButton(
                          backgroundColor: ColorManager.primary,
                          textColor: ColorManager.white,
                          text: "Get Started",
                          onPressed: () {
                            Navigator.of(context).pushNamed(Routes.register);
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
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
        ),
      ),
    );
  }

  void onContinueWithGooglePressed(BuildContext context) {
    context.read<AuthCubit>().userGoogleSignIn();
  }
}
