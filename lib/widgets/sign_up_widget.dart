import 'package:ascend/data/fonts.dart';
import 'package:ascend/screens/wakeup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../provider/google_sign_in.dart';
import '../provider/theme_provider.dart';

class SignUpWidget extends StatelessWidget {
  static const route='/signup';

  const SignUpWidget({Key? key}) : super(key: key);

  void guestPrefs() async{

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('guest', true);
    print("account set at guest");
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);

    return Scaffold(
       backgroundColor:HexColor("#2A3A75"),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                margin: EdgeInsets.only(top: 35),
                padding: EdgeInsets.all(20),
                child: Image.asset("images/login/ascend_image.png",)),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height*0.65,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.only(topRight: Radius.circular(15),topLeft: Radius.circular(15))
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     GestureDetector(
                  //       onTap:(){
                  //         final provider=Provider.of<GoogleSignInProvider>(context,listen:false);
                  //         provider.googleLogin();
                  //       },
                  //       child: Container(
                  //         width: 80,
                  //         height: 80,
                  //         decoration: BoxDecoration(
                  //             shape: BoxShape.circle,
                  //             border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer)
                  //         ),
                  //         padding: EdgeInsets.all(18),
                  //         child: SvgPicture.asset("images/login/icons8-google.svg"),
                  //
                  //       ),
                  //     ),
                  //     SizedBox(width: 20,),
                  //     Container(
                  //       width: 80,
                  //       height: 80,
                  //       decoration: BoxDecoration(
                  //           shape: BoxShape.circle,
                  //
                  //           border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer)
                  //       ),
                  //       padding: EdgeInsets.all(18),
                  //       child: SvgPicture.asset("images/login/icons8-facebook.svg"),
                  //
                  //     ),
                  //   ],
                  // ),
                  Text(
                    "Sign in with",

                    style: TextStyle(
                        fontFamily: bold,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,

                        // color: HexColor("#E9E9F7"),
                        fontSize: 18
                    ),
                  ),
                  Column(
                    children: [

                      GestureDetector(

                        onTap: (){
                          final provider=Provider.of<GoogleSignInProvider>(context,listen:false);
                          provider.googleLogin();
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 30,right: 30),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            height: 50,
                            decoration: BoxDecoration(
                                border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer),
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset("images/login/icons8-google.svg",width: 24,height: 24,),
                                SizedBox(width: 10,),
                                Text(
                                  "Sign in with Google",
                                  style: TextStyle(
                                    fontFamily: semiBold,
                                    fontSize: 18,
                                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                                  ),

                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),
                      GestureDetector(

                        onTap: (){
                          guestPrefs();
                          Navigator.pushNamed(context, WakeUpScreen.route);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 30,right: 30),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            height: 50,
                            decoration: BoxDecoration(
                                border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer),
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset("images/login/guest.svg"),
                                SizedBox(width: 10,),
                                Text(
                                  "Continue as guest",
                                  style: TextStyle(
                                    fontFamily: semiBold,
                                    fontSize: 18,
                                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                                  ),

                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),


                  RichText(
                      textAlign: TextAlign.center,

                      text: TextSpan(
                          text: "By continuing, you agree to Ascend’s ",
                          style: TextStyle(
                            fontFamily: light,
                              color: Theme.of(context).colorScheme.onPrimaryContainer,
                              fontSize: 12,
                              fontWeight: FontWeight.w100

                          ),
                          children: [
                            TextSpan(
                                text: "terms and\nconditions",
                                style: TextStyle(
                                    fontFamily: light,
                                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                                    fontSize: 12,
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.w100
                                )

                            ),
                            TextSpan(
                                text: " and ",
                                style: TextStyle(
                                    fontFamily: light,
                                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w100
                                )

                            ),
                            TextSpan(
                                text: "privacy policy",

                                style: TextStyle(
                                    fontFamily: light,
                                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                                    fontSize: 12,
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.w100
                                )
                            ),
                          ]
                      ))

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
