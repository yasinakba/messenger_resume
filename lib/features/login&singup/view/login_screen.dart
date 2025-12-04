import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:messenger_resume/constanst.dart';
import 'package:messenger_resume/features/feature_home/view/home_screen.dart';
import 'package:messenger_resume/features/feature_home/widget/home_text_field_widget.dart';
import 'package:messenger_resume/features/login&singup/controller/login_controller.dart';
import 'package:messenger_resume/features/login&singup/widget/text_field_widget.dart';
import 'package:messenger_resume/widgets/custome_button.dart';
import 'package:messenger_resume/widgets/four_digit_input.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => LoginController());
    return Scaffold(
      body: GetBuilder<LoginController>(
        builder: (controller) {
          return SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(height: 100.h),
                Image.asset('assets/images/img.png'),
                Expanded(
                  child: PageView(
                    physics: NeverScrollableScrollPhysics(),
                    controller: controller.pageController,
                    scrollDirection: Axis.horizontal,
                    children: [
                      /// start Login
                      Column(
                        children: [
                          const Spacer(),
                          HomeTextFieldWidget(
                            hint: 'Enter your user name',
                            textEditingController:
                            controller.userNameController,
                            icon: IconsaxPlusBold.personalcard,
                          ),
                          TextFieldNumberWidget(
                            hint: 'Enter your phone',
                            textEditingController:
                            controller.emailController,
                            icon: IconsaxPlusBold.call,
                          ),
                          CustomButton(
                            text: 'LOG IN',
                            onTap: () {
                              controller.goToPage(1);
                            },
                            color: controller.isTextEmpty
                                ? Colors.grey.shade400
                                : Colors.black,
                          ),
                          CustomButton(
                            text: 'CREATE YOUR ACCOUNT',
                            onTap: () {},
                            color: Colors.black,
                          ),
                          Text(
                            textAlign: TextAlign.center,
                            'Forgot Password?',
                            style: style.copyWith(
                              color: Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                        ],
                      ),
                      ///end login

                      ///ُStart receive code
                      Column(
                        children: [
                          const Spacer(),
                          FourDigitCodeInput(onCompleted: (String p1) {
                            controller.pageController.jumpToPage(3);
                          },),
                          // CustomButton(
                          //   text: 'Next',
                          //   onTap: () {
                          //     controller.goToPage(2);
                          //   },
                          //   color: controller.isTextEmpty
                          //       ? Colors.grey.shade400
                          //       : Colors.black,
                          // ),
                         TextButton(onPressed: () {

                         }, child:  Text(
                           textAlign: TextAlign.center,
                           'Did not Receive?',
                           style: style.copyWith(
                             color: Colors.red,
                             fontWeight: FontWeight.w600,
                           ),
                         ),),
                          const Spacer(),
                        ],
                      ),
                      /// end receive code

                      ///Start Complete profile
                      Column(
                        children: [
                          const Spacer(),
                          HomeTextFieldWidget(
                            hint: 'Enter your user name',
                            textEditingController:
                            controller.userNameController,
                            icon: IconsaxPlusBold.personalcard,
                          ),
                          HomeTextFieldWidget(
                            hint: 'full name',
                            textEditingController:
                            controller.displayNameController,
                            icon: IconsaxPlusBold.personalcard,
                          ),
                          CustomButton(
                            text: 'Register',
                            onTap: () {
                              Get.off(()=> HomeScreen());
                            },
                            color: controller.isTextEmpty
                                ? Colors.grey.shade400
                                : Colors.black,
                          ),
                          const Spacer(),
                        ],
                      ),
                      ///end Complete profile


                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
