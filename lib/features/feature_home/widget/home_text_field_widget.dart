import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTextFieldWidget extends StatelessWidget {
  String hint;
  TextEditingController textEditingController;
  IconData icon;

  HomeTextFieldWidget(
      {required this.hint, required this.textEditingController, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.h),
      padding: EdgeInsetsDirectional.symmetric(horizontal: 5.w),
      width: 350.w,
      height: 40.h,
      child: TextField(
        
        controller: textEditingController,
        onChanged: (value) {},
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          hintText: hint,
        ),
      ),
    );
  }
}
