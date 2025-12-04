import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frino_icons/frino_icons.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:messenger_resume/constanst.dart';
import 'package:messenger_resume/features/fature_contact/controller/contact_controller.dart';
import 'package:messenger_resume/features/fature_contact/view/contact_screen.dart';
import 'package:messenger_resume/features/feature_home/controller/home_controller.dart';
import 'package:messenger_resume/features/feature_home/widget/base_widget.dart';
import 'package:messenger_resume/features/feature_home/widget/home_text_field_widget.dart';
import 'package:messenger_resume/features/feature_profile/view/profile_screen.dart';
import 'package:messenger_resume/features/login&singup/widget/text_field_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      initState: (state) {
        Get.lazyPut(() => HomeController());
      },
      builder: (logic) {
        return BaseWidget(
          appBar: AppBar(
            toolbarHeight: 50.h,
            backgroundColor: Colors.white,
            elevation: 0,
            title: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Get.to(() => ProfileScreen());
                  },
                  child: CircleAvatar(backgroundColor: kGreen, radius: 30),
                ),
                SizedBox(width: 3.w),
                Text('Chat', style: style),
                Spacer(),
              ],
            ),
            actions: [
              iconWidget(icon: FrinoIcons.f_camera, onTap: () {}),
              iconWidget(icon: IconsaxPlusLinear.message, onTap: () {
                Get.to(()=> ContactScreen());
              }),
            ],
          ),
          body: Container(
            color: Colors.white,
            width: 360.w,
            height: 600.h,
            child: Column(
              children: [
                TextFieldWidget(
                  hint: 'search',
                  textEditingController: logic.searchController,
                  icon: FrinoIcons.f_search_2,
                ),
                if (logic.existChat)...[
                  ListTile(leading: CircleAvatar(radius: 20,child: Text('P'),),title: Text('Public chat room'),),
                ] else ...[
                  const Spacer(),
                  Text('Get Started', style: style.copyWith(fontWeight: FontWeight.w900,fontSize: 24.sp)),
                  SizedBox(height: 5.h),
                  Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Tap ', style: style.copyWith(fontWeight: FontWeight.w300)),
                        Icon(Icons.edit,fontWeight: FontWeight.w100,size: 20,),
                        Text(' to start a conversation', style: style.copyWith(fontWeight: FontWeight.w300)),
                      ],
                    ),
                  ),
                  const Spacer(),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget iconWidget({required IconData icon, required VoidCallback onTap}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 5.w),
    alignment: Alignment.center,
    height: 40.w,
    width: 40.w,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.grey.shade200,
    ),
    child: IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.black),
    ),
  );
}
