import 'package:chat_bubbles/bubbles/bubble_normal_audio.dart';
import 'package:chat_bubbles/bubbles/bubble_normal_image.dart';
import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:chat_bubbles/date_chips/date_chip.dart';
import 'package:chat_bubbles/message_bars/message_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:messenger_resume/features/feature_chat/controller/chat_controller.dart';
import 'package:messenger_resume/features/feature_home/entity/user_entity.dart';

import '../../../widgets/base_widget.dart';
import '../entity/messages_entity.dart';

class PrivateChatScreen extends StatefulWidget {
  final UserEntity otherUser;

  PrivateChatScreen({required this.otherUser});

  @override
  State<PrivateChatScreen> createState() => _PrivateChatScreenState();
}

class _PrivateChatScreenState extends State<PrivateChatScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatController>(initState: (state) {
      Get.lazyPut(() => ChatController(),);
    },builder: (controller) {
      return BaseWidget(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          leadingWidth: 40.w,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.black,
              size: 20.sp,
            ),
            onPressed: () => Get.back(),
          ),
          title: Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundImage: NetworkImage(
                  widget.otherUser.imageAddress ?? "https://i.pravatar.cc/150",
                ),
              ),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.otherUser.name ?? "Unknown",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Active ${widget.otherUser.lastSignedIn?.inMinutes ??
                        0}m ago",
                    style: TextStyle(color: Colors.green, fontSize: 12.sp),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.call, color: Colors.black),
              onPressed: () {},
            ),
            IconButton(
              icon: Icon(Icons.videocam, color: Colors.black),
              onPressed: () {},
            ),
          ],
        ),
        body: Stack(
          children: [
            // Message List
            Padding(
              padding: EdgeInsets.only(bottom: 80.h), // Space for input bar
              child: ListView.builder(
                itemCount: dummyMessageList.length,
                itemBuilder: (context, index) {
                  var message = dummyMessageList[index];
                  bool isMe = currentUser.userName == message.user.userName;
                  // SAFE LOCAL VARIABLES
                  String? currentAudioUrl = message.audioUrl;
                  String? currentImageUrl = message.imageUrl;

                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 5.h),
                    child: Column(
                      children: <Widget>[
                        // Optional Date Chip
                        if (index == 0)
                          DateChip(
                            date: DateTime.now(),
                            color: const Color(0x558AD3D5),
                          ),

                        // --- 1. AUDIO MESSAGE ---
                        if (currentAudioUrl != null &&
                            currentAudioUrl.isNotEmpty)
                          Obx(() {
                            // Check if THIS specific message is active
                            bool isMyAudioActive =
                                controller.currentAudioUrl.value ==
                                    currentAudioUrl;

                            return Listener(
                              onPointerDown: (event) =>
                              controller.tapPosition = event.position,
                              child: GestureDetector(
                                onLongPress: () =>
                                isMe
                                    ? controller.showMessageOptions(
                                  context: context,
                                  onEditPressed: () =>
                                      controller
                                          .editMessage(id: message.id),
                                  onDeletePressed: () =>
                                      controller
                                          .deleteMessage(id: message.id),
                                  tapPosition: controller.tapPosition,
                                )
                                    : null,

                                child: BubbleNormalAudio(
                                  color: isMe
                                      ? const Color(0xFFE8E8EE)
                                      : const Color(0xFF1B97F3),
                                  duration: isMyAudioActive
                                      ? controller.duration.value.inSeconds
                                      .toDouble()
                                      : 0,
                                  position: isMyAudioActive
                                      ? controller.position.value.inSeconds
                                      .toDouble()
                                      : 0,
                                  isPlaying:
                                  isMyAudioActive &&
                                      controller.isPlaying.value,
                                  isLoading:
                                  isMyAudioActive &&
                                      controller.isLoading.value,
                                  isPause:
                                  isMyAudioActive &&
                                      !controller.isPlaying.value,

                                  onSeekChanged: (val) {
                                    if (isMyAudioActive)
                                      controller.seekAudio(val);
                                  },
                                  onPlayPauseButtonClick: () {
                                    // Safe call because we use the local 'currentAudioUrl'
                                    controller.playAudioFromAsset(
                                      currentAudioUrl,
                                    );
                                  },
                                  isSender: isMe,
                                  sent: true,
                                ),
                              ),
                            );
                          })
                        // --- 2. IMAGE MESSAGE ---
                        else
                          if (currentImageUrl != null &&
                              currentImageUrl.isNotEmpty)
                            Listener(
                              onPointerDown: (event) =>
                              controller.tapPosition = event.position,
                              child: BubbleNormalImage(
                                onLongPress: () =>
                                isMe
                                    ? controller.showMessageOptions(
                                  context: context,
                                  onEditPressed: () =>
                                      controller.editMessage(id: message.id),
                                  onDeletePressed: () =>
                                      controller
                                          .deleteMessage(id: message.id),
                                  tapPosition: controller.tapPosition,
                                )
                                    : null,
                                id: 'id_$index',
                                image: _image(currentImageUrl),
                                color: Colors.transparent,
                                tail: true,
                                delivered: message.delivered,
                                isSender: isMe,
                              ),
                            )
                          // --- 3. TEXT MESSAGE ---
                          else
                            Listener(
                              onPointerDown: (event) =>
                              controller.tapPosition = event.position,
                              child: GestureDetector(
                                onLongPress: () =>
                                isMe
                                    ? controller.showMessageOptions(
                                  context: context,
                                  onEditPressed: () =>
                                      controller.editMessage(id: message.id),
                                  onDeletePressed: () =>
                                      controller
                                          .deleteMessage(id: message.id),
                                  tapPosition: controller.tapPosition,
                                )
                                    : null,

                                child: BubbleSpecialThree(
                                  text: message.text,
                                  color: isMe
                                      ? const Color(0xFFE8E8EE)
                                      : const Color(0xFF1B97F3),
                                  tail: true,
                                  textStyle: TextStyle(
                                    color: isMe ? Colors.black : Colors.white,
                                    fontSize: 16.sp,
                                  ),
                                  isSender: isMe,
                                  delivered: message.delivered,
                                ),
                              ),
                            ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // --- Input Bar ---
            Align(
              alignment: Alignment.bottomCenter,
              child: MessageBar(
                onSend: (msg) {
                  if (msg
                      .trim()
                      .isNotEmpty) {
                    setState(() {
                      dummyMessageList.add(
                        MessageEntity(
                          id: dummyMessageList.indexOf(dummyMessageList.last) +
                              1,
                          user: currentUser,
                          time: Duration(days: 1),
                          text: msg,
                          delivered: false,
                        ),
                      );
                      print(dummyMessageList.last.id);
                    });
                  }
                },
                actions: [
                  Padding(
                    padding: EdgeInsets.only(left: 8.w, right: 8.w),
                    child: InkWell(
                      child: Icon(Icons.add, color: Colors.blue, size: 24.sp),
                      onTap: () {},
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 8.w, right: 8.w),
                    child: InkWell(
                      child: Icon(
                        Icons.camera_alt,
                        color: Colors.blue,
                        size: 24.sp,
                      ),
                      onTap: () {},
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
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