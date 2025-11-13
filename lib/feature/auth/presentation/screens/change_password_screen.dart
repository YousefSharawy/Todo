import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/core/utils/app_validator.dart';
import 'package:todo/core/widgets/custom_elevated_button.dart';
import 'package:todo/core/widgets/custom_text_field.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_states.dart';
import '../../../../core/utils/ui_utils.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});

  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final receivedEmail = ModalRoute.of(context)?.settings.arguments as String?;
    final authCubit = context.read<AuthCubit>();

    return BlocListener<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is UpdateUsePasswordLoadding) {
          UiUtils.showLoading(context);
        } else if (state is UpdateUsePasswordSuccss) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage("Password has been changed");
          Navigator.of(context).pop();
        } else if (state is UpdateUsePasswordError) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage(state.message);
        } else if (state is SendOTPToUserLoading) {
          UiUtils.showLoading(context);
        } else if (state is SendOTPToUserSuccss) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage("OTP sent successfully");
          authCubit.startTimer();
        } else if (state is SendOTPToUserError) {
          UiUtils.hideLoading(context);
          UiUtils.showMessage(state.message);
        }
      },
      child: WillPopScope(
        onWillPop: () async {
          _disposeControllers();
          return true;
        },
        child: Scaffold(
          backgroundColor: ColorManager.background,
          appBar: AppBar(
            backgroundColor: ColorManager.background,
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                _disposeControllers();
                Navigator.of(context).pop();
              },
            ),
            title: Text(
              "Reset Password",
              style: TextStyle(
                color: ColorManager.textTitle,
                fontSize: FontSizeManager.s18,
                fontWeight: FontWeightManager.bold,
              ),
            ),
          ),
          body: Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 15.0.w,
                        right: 15.0.w,
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 15.h),
                          Text(
                            "Enter the code.",
                            style: TextStyle(
                              fontSize: FontSizeManager.s22,
                              fontWeight: FontWeight.bold,
                              color: ColorManager.textTitle,
                            ),
                          ),
                          SizedBox(height: 15.h),
                          Text(
                            "We sent a code to your email. Enter it below",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: FontSizeManager.s16,
                              color: ColorManager.subTitleText,
                            ),
                          ),
                          Text(
                            "to continue.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: FontSizeManager.s16,
                              color: ColorManager.subTitleText,
                            ),
                          ),
                          SizedBox(height: 15.h),
                          CustomTextField(
                            label: const Text("OTP"),
                            hintText: "Enter verification code",
                            textEditingController: _otpController,

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "OTP is required";
                              }
                              if (value.length < 6) {
                                return "OTP must be 6 digits";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20.h),
                          CustomTextField(
                            isPassword: true,
                            label: const Text("New password"),
                            hintText: "Enter your new password",
                            textEditingController: _newPasswordController,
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
                          CustomTextField(
                            isPassword: true,
                            label: const Text("Confirm new password"),
                            hintText: "Confirm your password",
                            textEditingController: _confirmPasswordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Confirmation is required";
                              }
                              if (value != _newPasswordController.text) {
                                return "Passwords must match";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20.h),
                          _buildResendOtpButton(authCubit, receivedEmail),
                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: 32.h,
                    left: 15.w,
                    right: 15.w,
                  ),
                  child: CustomElevatedButton(
                    backgroundColor: ColorManager.primary,
                    textColor: ColorManager.white,
                    text: "Confirm",
                    onPressed: () => _onConfirmPressed(context, receivedEmail),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResendOtpButton(AuthCubit authCubit, String? receivedEmail) {
    return ValueListenableBuilder<bool>(
      valueListenable: authCubit.canResend,
      builder: (context, canResend, _) {
        return ValueListenableBuilder<int>(
          valueListenable: authCubit.remainingSeconds,
          builder: (context, remainingSeconds, _) {
            return GestureDetector(
              onTap: canResend && receivedEmail != null
                  ? () => authCubit.sendOtpToUser(receivedEmail)
                  : null,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  canResend
                      ? "Resend OTP"
                      : "Resend OTP in ${remainingSeconds}s",
                  style: TextStyle(
                    fontSize: FontSizeManager.s13,
                    fontWeight: FontWeightManager.bold,
                    color: canResend
                        ? ColorManager.primary
                        : ColorManager.subTitleText,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _disposeControllers() {
    _otpController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
  }

  void _onConfirmPressed(BuildContext context, String? email) {
    if (email == null || email.isEmpty) {
      UiUtils.showMessage("Email is missing. Please try again.");
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().updateUserPassword(
        email,
        _otpController.text,
        _newPasswordController.text,
      );
    }
  }
}
