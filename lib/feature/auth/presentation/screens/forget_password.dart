import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/core/utils/app_validator.dart';
import 'package:todo/core/utils/ui_utils.dart';
import 'package:todo/core/widgets/custom_elevated_button.dart';
import 'package:todo/core/widgets/custom_text_field.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_states.dart';

import '../../../../core/routes/routes.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});

  final emailTextController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is SendOTPToUserSuccss) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage("OTP is sent to your email");

          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.of(context).pushReplacementNamed(
              Routes.confirmPassword,
              arguments: emailTextController.text,
            );
          });
        } else if (state is SendOTPToUserError) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage(state.message);
        } else if (state is SendOTPToUserLoading) {
          UiUtils.showLoading(context);
        }
      },
      child: Scaffold(
        backgroundColor: ColorManager.background,
        appBar: AppBar(
          backgroundColor: ColorManager.background,
          centerTitle: true,
          title: Text(
            "Reset Password",
            style: TextStyle(
              color: ColorManager.textTitle,
              fontSize: FontSizeManager.s18,
              fontWeight: FontWeightManager.bold,
            ),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 15.0.w,
              right: 15.w,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 25.h),
                          CustomTextField(
                            label: Text("Email"),
                            hintText: "Enter your email",
                            textEditingController: emailTextController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Email is required";
                              } else if (!AppValidator.isEmail(value)) {
                                return "Email is not valid";
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 32.h),
                    child: CustomElevatedButton(
                      backgroundColor: ColorManager.primary,
                      textColor: ColorManager.white,
                      text: "Send OTP",
                      onPressed: () {
                        sendOTPPressed(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _disposeControllers() {
    emailTextController.dispose();
  }

  void sendOTPPressed(BuildContext context) {
    if (formKey.currentState!.validate()) {
      context.read<AuthCubit>().sendOtpToUser(emailTextController.text);
    }
  }
}
