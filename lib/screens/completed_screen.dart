import 'dart:async';

import 'package:ascend/data/fonts.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:lottie/lottie.dart';

class CompletedScreen extends StatefulWidget {
  static const route='/completed';

  const CompletedScreen({Key? key}) : super(key: key);

  @override
  State<CompletedScreen> createState() => _CompletedScreenState();
}

class _CompletedScreenState extends State<CompletedScreen> with SingleTickerProviderStateMixin{


  late AnimationController controller;

  late Animation<double> animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller=AnimationController(vsync: this,duration: Duration(seconds: 1, milliseconds: 500));
    animation=CurvedAnimation(parent: controller, curve: Curves.easeInOut);

    controller.forward();

    Timer(
        Duration(seconds: 3,milliseconds: 500),
            () =>
            Navigator.pop(context)


    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: HexColor("#F2F4F7"),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height*0.15,),
            Container(
              width: MediaQuery.of(context).size.width*0.7,
              height: MediaQuery.of(context).size.width*0.7,
              child: Lottie.asset(
                  "lottie/completed.json",

                  repeat: false
              ),
            ),
            FadeTransition(
              opacity: animation,
              child: Text("Task Completed",
              style: TextStyle(
                fontFamily: bold,
                fontSize: 28,

              ),

              ),
            )
          ],
        ),
      ),
    );
  }
}
