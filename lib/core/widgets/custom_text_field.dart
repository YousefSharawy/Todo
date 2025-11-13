import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';

class CustomTextField extends StatefulWidget {
  TextEditingController textEditingController;
  bool isPassword;
  Widget label;
  String hintText;
  String? Function(String?)? validator;

  CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.textEditingController,
    required this.validator,
    this.isPassword = false,
  });

  @override
  State<CustomTextField> createState() => _CustomeTextFieldState();
}

class _CustomeTextFieldState extends State<CustomTextField> {
  late bool isObsecure = widget.isPassword;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only( bottom: 6.h),
          child: DefaultTextStyle(
            style: TextStyle(
              fontSize: FontSizeManager.s15,
              fontWeight: FontWeightManager.medium,
              color: ColorManager.textFieldLabel,
            ),
            child: widget.label,
          ),
        ),
        Container(
          width: 353.w,
          height: 59.h,
          decoration: BoxDecoration(
            border: Border.all(color: ColorManager.textFieldBorder, width: 1.5),
            color: ColorManager.white,
          ),
          child: TextFormField(
            textAlign: TextAlign.start,
             textAlignVertical: TextAlignVertical.center,
            style: TextStyle(
              color: ColorManager.black,
              fontSize: FontSizeManager.s15,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 14.h),
              hintText: widget.hintText,
              hintStyle: TextStyle(
                color: ColorManager.subTitleText,
                fontSize: FontSizeManager.s15,
                fontWeight: FontWeightManager.regular,
              ),
              border: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              suffixIcon: widget.isPassword
                  ? IconButton(
                      onPressed: () {
                        setState(() {
                          isObsecure = !isObsecure;
                        });
                      },
                      icon: Icon(
                        isObsecure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: ColorManager.subTitleText,
                      ),
                    )
                  : null,
            ),
            controller: widget.textEditingController,
            validator: widget.validator,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            obscureText: isObsecure,
          ),
        ),
      ],
    );
  }
}