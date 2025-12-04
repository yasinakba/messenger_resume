import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:messenger_resume/features/login&singup/view/login_screen.dart';

class BaseWidget extends StatefulWidget {
  final AppBar? appBar;
   Widget body = LoginScreen();
   BaseWidget({this.appBar,required this.body});

  @override
  State<BaseWidget> createState() => _BaseWidgetState();
}

class _BaseWidgetState extends State<BaseWidget> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.appBar,
      body: widget.body,
      // bottomNavigationBar: AnimatedBottomNavigationBar(
      //     inactiveColor: Colors.black54,
      //     activeColor: Colors.black,
      //     icons: [IconsaxPlusBold.home_2,IconsaxPlusBold.info_circle],
      //     activeIndex: index,
      //     gapLocation: GapLocation.center,
      //     notchSmoothness: NotchSmoothness.smoothEdge,
      //     leftCornerRadius: 32,
      //     rightCornerRadius: 32,
      //     onTap: (index){
      //       setState(() {
      //         this.index = index;
      //         if(this.index == 0){
      //           // widget.body = HomeScreen();
      //         }else if(this.index == 1){
      //           // body = InfoScreen();
      //         }
      //       });
      //     }),
    );
  }
}
