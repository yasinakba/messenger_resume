import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class BaseWidget extends StatefulWidget {
  int index = 0;
  final AppBar? appBar;
  final Widget body;
  BaseWidget({this.appBar,required this.body});

  @override
  State<BaseWidget> createState() => _BaseWidgetState();
}

class _BaseWidgetState extends State<BaseWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: widget.appBar,
      body: SafeArea(child: widget.body),
      // bottomNavigationBar: CurvedNavigationBar(
      //   color: Colors.amber,
      //   onTap: (value) => widget.index = value,
      //   items: [
      //   Icon(IconsaxPlusBold.home,size: 30,color: Colors.white,),
      //   Icon(IconsaxPlusBold.search_normal_1,size: 30,color: Colors.white,),
      // ],index: widget.index,backgroundColor: Colors.white,animationCurve: Curves.easeInOut,buttonBackgroundColor: Colors.black,),
    );
  }
}
