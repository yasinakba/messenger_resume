import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController{
  TextEditingController userNameController = TextEditingController();
  TextEditingController displayNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController otpCode = TextEditingController();
  PageController pageController = PageController();

  bool isTextEmpty = true;
  void goToPage(int pageIndex) {
    if(!isTextEmpty) {
      pageController.animateToPage(
        pageIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      isTextEmpty = true;
      update();
    }else{
      isTextEmpty = false;
      update();
    }
  }
  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}