import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/assets_manager.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/core/utils/app_validator.dart';
import 'package:todo/core/utils/ui_utils.dart';
import 'package:todo/core/widgets/custom_elevated_button.dart';
import 'package:todo/core/widgets/custom_text_field.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_states.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailEditingController = TextEditingController();
  final passwordEditingController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(backgroundColor: ColorManager.white),
      body: Form(
        key: formKey,
        child: BlocListener<AuthCubit, AuthStates>(
          listener: (_, state) {
            if (state is LoginSuccess) {
              UiUtils.hideLoading(context);
              UiUtils.showMessage("Login succss");
              Navigator.pushNamedAndRemoveUntil(
  context,
  Routes.quote,
  (route) => false,
);
            } else if (state is LoginError) {
              UiUtils.hideLoading(context);
              UiUtils.showMessage(state.message);
            } else if (state is LoginLoading) {
              UiUtils.showLoading(context);
            }
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 12.0.w,
              right: 12.0.w,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20.h,
            ),
            child: Column(
              children: [
                SizedBox(height: 60.h),
                Image.asset(
                  AssetsManager.outlinedDoneIcon,
                  width: 47.w,
                  height: 46.h,
                  fit: BoxFit.fill,
                ),
                SizedBox(height: 18.h),
                Text(
                  "Welcome Back!",
                  style: TextStyle(
                    color: ColorManager.textTitle,
                    fontSize: FontSizeManager.s30,
                    fontWeight: FontWeightManager.bold,
                  ),
                ),
                SizedBox(height: 18.h),
                Text(
                  "Log in to continue to your tasks.",
                  style: TextStyle(
                    color: ColorManager.subTitleText,
                    fontSize: FontSizeManager.s15,
                    fontWeight: FontWeightManager.regular,
                  ),
                ),
                SizedBox(height: 36.h),
                CustomTextField(
                  label: Text("Email"),
                  hintText: "Enter your email address",
                  textEditingController: emailEditingController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email is required";
                    } else if (!AppValidator.isEmail(value)) {
                      return "Email is not valid";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                CustomTextField(
                  hintText: "Enter your password",
                  isPassword: true,
                  label: Text("Password"),
                  textEditingController: passwordEditingController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password is required";
                    } else if (!AppValidator.isPassword(value)) {
                      return "Password is not valid";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15.h),
                Padding(
                  padding: EdgeInsets.only(right: 17.w),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed(Routes.sendotp);
                      },
                      child: Text(
                        "Forget Password?",
                        style: TextStyle(
                          fontSize: FontSizeManager.s13,
                          fontWeight: FontWeightManager.bold,
                          color: ColorManager.primary,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 35.h),
                CustomElevatedButton(
                  text: "Log In",
                  onPressed: () => _onLoginPressed(context),
                  backgroundColor: ColorManager.primary,
                  textColor: ColorManager.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _disposeControllers() {
    emailEditingController.dispose();
    passwordEditingController.dispose();
  }

  void _onLoginPressed(BuildContext context) {
    if (formKey.currentState!.validate()) {
      BlocProvider.of<AuthCubit>(
        context,
      ).userLogin(emailEditingController.text, passwordEditingController.text);
    }
  }
}