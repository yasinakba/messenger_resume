import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frino_icons/frino_icons.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:messenger_resume/constanst.dart';
import 'package:messenger_resume/features/fature_contact/controller/contact_controller.dart';
import 'package:messenger_resume/features/feature_chat/controller/chat_controller.dart';
import 'package:messenger_resume/features/feature_chat/entity/messages_entity.dart';
import 'package:messenger_resume/features/feature_chat/view/private_chat_screen.dart';
import 'package:messenger_resume/features/feature_home/entity/user_entity.dart';
import 'package:messenger_resume/features/feature_home/widget/base_widget.dart';
import 'package:messenger_resume/features/login&singup/widget/text_field_widget.dart';

// Ensure you have currentUser defined somewhere globally or passed in
UserEntity currentUser = dummyUserList[0]; // Example

class ContactScreen extends StatefulWidget {
  @override
  State<ContactScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ContactScreen> {
  @override
  Widget build(BuildContext context) {
    // Initialize the controller here
    final ContactController controller = Get.put(ContactController());

    return BaseWidget(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(width: 10.w,),
                SizedBox(
                  width: 85.w,
                  height: 85.h,
                  child: Stack(
                    clipBehavior: Clip.none, // Allows the badge to slightly overlap edges if needed
                    children: [
                      // Avatar
                      Center(
                        child: CircleAvatar(
                          radius: 40.r, // Use .r for responsive radius
                          backgroundImage: AssetImage('$baseAssetAddress/avatar.jpg'),
                          backgroundColor: Colors.grey[200], // Fallback color
                        ),
                      ),

                      // Notification Badge
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: Colors.pinkAccent,
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white, width: 2.5), // Cleaner border
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            '+99',
                            style: style.copyWith(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              height: 1.2, // Fixes text alignment inside the pill
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(width: 10.w,),
                Text('Contact', style: style.copyWith(fontWeight: FontWeight.w900,fontSize: 25.sp)),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(FrinoIcons.f_camera, color: Colors.black),
                  ),
                ),
              ],
            ),
            TextFieldWidget(hint: 'search', textEditingController: controller.searchController, icon: IconsaxPlusBold.search_normal),
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => Get.to(()=> PrivateChatScreen(otherUser: currentUser)),
                  child: Expanded(
                    child: ListTile(
                      title: Row(
                        children: [
                          SizedBox(
                            width: 85.w,
                            height: 85.h,
                            child: Stack(
                              clipBehavior: Clip.none, // Allows the badge to slightly overlap edges if needed
                              children: [
                                // Avatar
                                Center(
                                  child: Container(
                                    margin: EdgeInsets.symmetric(horizontal: 3),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border:Border.all(color: Colors.blue,width: 4),
                                    ),
                                    child: CircleAvatar(
                                      radius: 40.r, // Use .r for responsive radius
                                      backgroundImage: AssetImage('$baseAssetAddress/avatar.jpg'),
                                      backgroundColor: Colors.grey[200], // Fallback color
                                    ),
                                  ),
                                ),
                  
                                // Notification Badge
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade100,
                                      shape: BoxShape.rectangle,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.white, width: 2.5), // Cleaner border
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          blurRadius: 4,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      '11 m',
                                      style: style.copyWith(
                                        color: Colors.black,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                        height: 1.2, // Fixes text alignment inside the pill
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Text('data',style: style.copyWith(color: Colors.black54),),
                              RichText(
                                textAlign: TextAlign.center,
                                  overflow: TextOverflow.ellipsis,
                                  text: TextSpan(children: [
                                    TextSpan(text:'ttttt  ',style: style.copyWith(color: Colors.black54)),
                                    TextSpan(text:'5:04 PM',style: style.copyWith(color: Colors.black54)),
                                  ])),
                            ],
                          )
                        ],
                      ),
                        trailing: Icon(FrinoIcons.f_check_circle,color: Colors.grey.shade400,fontWeight: FontWeight.w900,size: 18.sp,),
                    ),
                  ),
                );
              },),
            ),
          ],
        ),
      ),
    );
  }

  Widget _image(String url) {
    return Container(
      constraints: BoxConstraints(minHeight: 20.h, minWidth: 20.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          width: 200.w,
          // height: 150.h,
          errorBuilder: (context, error, stackTrace) => Container(
            width: 200.w,
            height: 150.h,
            color: Colors.grey[300],
            child: Icon(Icons.broken_image),
          ),
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              width: 200.w,
              height: 150.h,
              color: Colors.grey[300],
              child: const Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }
}
