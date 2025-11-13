import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:todo/core/resources/assets_manager.dart';
import 'package:todo/core/resources/color_manager.dart';

class UiUtils {
  static void hideLoading(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  static void showMessage(String message) =>
      Fluttertoast.showToast(msg: message, toastLength: Toast.LENGTH_LONG);

  static void showLoading(BuildContext context) {
    Future.delayed(Duration.zero, () {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Center(
            child: SizedBox(
              height: 150.h,
              width: 150.w,
              child: Lottie.asset(
                AssetsManager.loadingIndicator,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      );
    });
  }
}
