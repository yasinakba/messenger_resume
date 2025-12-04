import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frino_icons/frino_icons.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:messenger_resume/constanst.dart'; // Ensure this path is correct
import 'package:messenger_resume/features/feature_home/widget/base_widget.dart';
import 'package:messenger_resume/features/feature_home/widget/home_text_field_widget.dart';
import 'package:messenger_resume/features/feature_profile/controller/profile_controller.dart'; // Ensure this path is correct

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(initState:(state) {
      Get.lazyPut(() => ProfileController(),);
    },builder: (logic) {
      return BaseWidget(
        appBar: AppBar(
          backgroundColor: Color(0xfff1f1f1),
          title: Text('Me', style: style),
          leading: IconButton(
            // Pass context directly here
            onPressed: () {},
            icon: Icon(IconsaxPlusBold.arrow_left_3),
          ),
        ),
        body: Ink(
          width: 360.w,
          height: 690.h,
          child: Column(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Ink(
                color: Color(0xfff1f1f1),
                width: 360.w,
                height: 150.h,
                child: Stack(
                  alignment: AlignmentDirectional.center,
                  children: [
                    Positioned(
                      top: 0,
                      child: CircleAvatar(
                        radius: 80,
                        backgroundImage: AssetImage(
                            '$baseAssetAddress/avatar.jpg',),
                      ),
                    ),
                    PositionedDirectional(
                        bottom: 30,
                        end: 100.w,
                        child: Container(
                            decoration: BoxDecoration(
                              color: Colors.lightBlueAccent.shade100,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(onPressed: () => logic.selectImage(context:context), icon: Icon(FrinoIcons.f_camera)))),
                    Positioned(
                      bottom: 0,
                      child: TextButton.icon(
                        onPressed: () => showEditDialog(context: context),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        icon: Icon(
                          IconsaxPlusBold.edit,
                          color: Color(0xffc058a1),
                          fontWeight: FontWeight.w900,
                          size: 22,
                        ),
                        label: Text(
                          'Edit Profile',
                          style: style.copyWith(color: Color(0xffc058a1)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                alignment: AlignmentDirectional.centerStart,
                margin: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('+98 09945040125', style: style),
                    Text(
                      'Mobile',
                      style: style.copyWith(
                          fontWeight: FontWeight.w300, fontSize: 14.sp),
                    ),
                    Text(
                      'Every one want it, arrive it',
                      style: style.copyWith(
                          fontWeight: FontWeight.w500, fontSize: 14.sp),
                    ),
                    Text(
                      'Bio',
                      style: style.copyWith(
                          fontWeight: FontWeight.w300, fontSize: 14.sp),
                    ),
                    Row(
                      children: [
                        Text(
                          '@YasinAK',
                          style: style.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: Colors.lightBlueAccent.shade700),
                        ),
                        Spacer(),
                        IconButton(
                            onPressed: () {},
                            icon: Icon(
                              IconsaxPlusBold.scan_barcode,
                              color: Colors.lightBlueAccent.shade700,
                            ))
                      ],
                    ),
                    Text(
                      'Username',
                      style: style.copyWith(
                          fontWeight: FontWeight.w300, fontSize: 14.sp),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }


// Moved the function inside the class or kept outside, but fixed syntax
}

void showEditDialog({required BuildContext context}) {
  final logic = Get.find<ProfileController>();

  showDialog(
    context: context,
    barrierDismissible: true, // tap outside to dismiss
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Edit Profile",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20.h),

                // Name Field
                HomeTextFieldWidget(
                  hint: 'Phone',
                  textEditingController: logic.phoneController,
                  icon: IconsaxPlusLinear.mobile,
                ),
                SizedBox(height: 15.h),
                HomeTextFieldWidget(
                  hint: 'Name',
                  textEditingController: logic.nameController,
                  icon: IconsaxPlusBold.user,
                ),
                SizedBox(height: 15.h),

                // Bio Field
                HomeTextFieldWidget(
                  hint: 'Bio',
                  textEditingController: logic.bioController,
                  icon: IconsaxPlusBold.info_circle,
                ),
                SizedBox(height: 25.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Cancel Button
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 10.h),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r)),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),

                    // Save Button
                    TextButton(
                      onPressed: () {
                        logic.editProfile();
                        // logic.updateProfile(); // call your update method
                        Navigator.pop(context);
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Color(0xffc058a1),
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 10.h),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r)),
                      ),
                      child: Text(
                        "Save",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

