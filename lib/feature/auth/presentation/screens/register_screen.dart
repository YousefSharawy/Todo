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

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final nameEditingController = TextEditingController();
  final emailEditingController = TextEditingController();
  final passwordEditingController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(backgroundColor: ColorManager.white,
      toolbarHeight: 30.0.h,),
      body: Form(
        key: formKey,
        child: BlocListener<AuthCubit, AuthStates>(
          listener: (_, state) {
            if (state is RegisterSuccess) {
              UiUtils.hideLoading(context);
              UiUtils.showMessage("We have send a verfication link press on it to confirm your account");
              Navigator.of(context).pushReplacementNamed(Routes.login);
            } else if (state is RegisterError) {
              UiUtils.hideLoading(context);
              UiUtils.showMessage(state.message);
            } else if (state is RegisterLoading) {
              UiUtils.showLoading(context);
            }
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 15.0.w,
              right: 15.0.w,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20.h,
            ),
            child: Column(
              children: [
                SizedBox(height: 90,),
                Image.asset(
                  AssetsManager.outlinedDoneIcon,
                  width: 47.w,
                  height: 47.h,
                  fit: BoxFit.fill,
                ),
                SizedBox(height: 25.h),
                Text(
                  "Create Your Account",
                  style: TextStyle(
                    color: ColorManager.textTitle,
                    fontSize: FontSizeManager.s30,
                    fontWeight: FontWeightManager.bold,
                  ),
                ),
                SizedBox(height: 13.h),
                Text(
                  "Start organizing your tasks.",
                  style: TextStyle(
                    color: ColorManager.subTitleText,
                    fontSize: FontSizeManager.s15,
                    fontWeight: FontWeightManager.regular,
                  ),
                ),
                SizedBox(height: 26.h),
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
                  label: Text("Username"),
                  hintText: "Choose a username",
                  textEditingController: nameEditingController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "username is required";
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
      return "Weak password. Add uppercase, number & symbol";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                CustomElevatedButton(
                  text: "Create Your Account",
                  onPressed: () => _onSignUpPressed(context),
                  backgroundColor: ColorManager.primary,
                  textColor: ColorManager.white,
                ),
                SizedBox(height: 30.h),
                // FIXED: Wrap Row with Flexible content to prevent overflow
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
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
                        Navigator.of(context).pushReplacementNamed(Routes.login);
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
    );
  }

  void _disposeControllers() {
    nameEditingController.dispose();
    nameEditingController.clear();
    emailEditingController.dispose();
    emailEditingController.clear();
    passwordEditingController.dispose();
    passwordEditingController.clear();
  }

  void _onSignUpPressed(BuildContext context) {
    if (formKey.currentState!.validate()) {
      BlocProvider.of<AuthCubit>(context).userRegister(
        emailEditingController.text,
        nameEditingController.text,
        passwordEditingController.text,
      );
    }
  }
}