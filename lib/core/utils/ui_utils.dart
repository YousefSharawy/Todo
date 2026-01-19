import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:todo/core/resources/assets_manager.dart';

class UiUtils {
  static bool _isLoadingShowing = false;

  static void hideLoading(BuildContext context) {
    if (_isLoadingShowing) {
      _isLoadingShowing = false;
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  static void showMessage(String message) =>
      Fluttertoast.showToast(msg: message, toastLength: Toast.LENGTH_LONG);

  static void showLoading(BuildContext context) {
    if (_isLoadingShowing) return; 
    
    _isLoadingShowing = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) => PopScope(
        canPop: false,
        child: Dialog(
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
      ),
    );
  }
}