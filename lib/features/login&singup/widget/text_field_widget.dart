import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:messenger_resume/features/login&singup/controller/login_controller.dart';
import 'package:get/get.dart';

class TextFieldWidget extends StatelessWidget {
  String hint;
  TextEditingController textEditingController;
  IconData icon;

  TextFieldWidget(
      {required this.hint, required this.textEditingController, required this.icon});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => LoginController(),);
    return GetBuilder<LoginController>(builder: (controller) {
      return Container(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 5.w),
        width: 350.w,
        height: 40.h,
        child: TextField(
          controller: textEditingController,
          onChanged: (value) {
            if(controller.emailController.text.isNotEmpty&&controller.userNameController.text.isNotEmpty){
              controller.isTextEmpty = false;
              controller.update();
            }else{
              controller.isTextEmpty = true;
              controller.update();
            }
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade200,
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            hintText: hint,
          ),
        ),
      );
    });
  }
}
class TextFieldNumberWidget extends StatelessWidget {
  String hint;
  TextEditingController textEditingController;
  IconData icon;

  TextFieldNumberWidget(
      {required this.hint, required this.textEditingController, required this.icon});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => LoginController(),);
    return GetBuilder<LoginController>(builder: (controller) {
      return Container(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 5.w),
        width: 350.w,
        height: 40.h,
        child: TextField(
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly
          ],
          controller: textEditingController,
          onChanged: (value) {
            if(controller.emailController.text.isNotEmpty&&controller.userNameController.text.isNotEmpty){
              controller.isTextEmpty = false;
              controller.update();
            }else{
              controller.isTextEmpty = true;
              controller.update();
            }
          },
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
            ),
            hintText: hint,
          ),
        ),
      );
    });
  }
}
