import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:messenger_resume/constanst.dart';

class CustomButton extends StatelessWidget {
 final String text;
 final Color color;
 final VoidCallback onTap;
 CustomButton({ required this.text,required this.onTap, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.all(5.h),
      child: Material(
        borderRadius: BorderRadius.circular(15),
        color: color,
        child: GestureDetector(
          onTap: onTap,
          onDoubleTap: () {},
          child: Container(
            alignment: Alignment.center,
            padding: EdgeInsetsDirectional.all(10.h),
            width: double.infinity,
            height: 40.h,
            child: Text(text,style: style.copyWith(color: Colors.white),),
          ),
        ),
      ),
    );
  }
}
