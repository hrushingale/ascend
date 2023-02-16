import 'package:ascend/data/fonts.dart';
import 'package:ascend/main.dart';
import 'package:ascend/provider/settings_provider.dart';
import 'package:ascend/provider/sleep_schedule_provider.dart';
import 'package:ascend/widgets/settings_row.dart';
import 'package:ascend/widgets/sleep_schedule.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../provider/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);
  static const route='/settings';

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return Scaffold(

      // backgroundColor: HexColor("#191927"),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
                  Column(
                children: [
                  SizedBox(height: 10,),
                  Row(
                    children: [

                      IconButton(
                        icon: Icon(Icons.arrow_back, color: HexColor("#FBFBFB")),
                        onPressed: (){

                        },


                      ),
                      SizedBox(width: 10,),
                      Text(

                        "Settings",
                        style: TextStyle(
                          fontFamily: extraBold,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                            color: HexColor("#FBFBFB")

                        ),
                      ),



                    ],
                  ),

                  ]
              ),
                  Image.asset("images/settings/coverphoto.png"),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children:[

                    SleepSchedule(),

                    SizedBox(height: 10,),
                    GestureDetector(
                        onTap: (){
                          context.read<SettingsProvider>().launchInBrowser(Uri(scheme:'https',host: 'play.google.com',path: "/store/apps/details",query: "id=com.tokn.ascend"));
                        },
                        child: SettingsRow(text: 'Rate app', icon: "images/settings/rate.svg")),
                    GestureDetector(

                        onTap: (){
                          context.read<SettingsProvider>().launchEmail();

                        },
                        child: SettingsRow(text: 'Feedback', icon: "images/settings/feedback.svg")),
                    GestureDetector(

                        onTap: (){
                          context.read<SettingsProvider>().shareApp();

                        },
                        child: SettingsRow(text: 'Share app', icon: "images/settings/share.svg")),
                    SettingsRow(text: 'Image attribution', icon: "images/settings/image.svg"),
                    Padding(
                      padding: const EdgeInsets.only(top: 10.0,bottom: 10),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height*0.09,
                        decoration: BoxDecoration(
                            border: Border.all(color: HexColor("#292951"),width: 1),
                            borderRadius: BorderRadius.circular(10)
                        ),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 20,right: 20),
                                  child: SvgPicture.asset("images/settings/notifications.svg",color: HexColor("#DF8D2E"),),
                                ),

                                Text(
                                  "Notifications",
                                  style: TextStyle(
                                      fontFamily: bold,
                                      // color: HexColor("#E9E9F7"),
                                      fontSize: 16,
                                  ),

                                ),
                              ],
                            ),
                            Transform.scale(
                              scaleX: 0.8,
                              scaleY: 0.8,
                              child: Switch.adaptive(
                                  value: context.watch<SettingsProvider>().notificationToggle,
                                  activeColor: HexColor("#DF8D2E"),
                                  onChanged: (value){
                                    context.read<SettingsProvider>().setNotificationToggle();
                                  }

                              ),
                            )

                          ],
                        ),

                      ),
                    ),
                    GestureDetector(

                        onTap: (){
                          context.read<SettingsProvider>().launchInBrowser(Uri(scheme:'https',host: 'www.tokntech.com',path: '/privacy-policy'));

                        },
                        child: SettingsRow(text: 'Privacy policy', icon: "images/settings/privacy.svg")),
                    SettingsRow(text: 'Color', icon: "images/settings/color.svg"),
                    Padding(
                      padding: const EdgeInsets.only(top: 10.0,bottom: 10),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height*0.09,
                        decoration: BoxDecoration(
                            border: Border.all(color: HexColor("#292951"),width: 1),
                            borderRadius: BorderRadius.circular(10)
                        ),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 20,right: 20),
                                  child: SvgPicture.asset("images/settings/lightmode.svg",color: HexColor("#DF8D2E"),),
                                ),

                                Text(
                                  "Light mode",
                                  style: TextStyle(
                                      fontFamily: bold,
                                      // color: HexColor("#E9E9F7"),
                                      fontSize: 16,
                                  ),

                                ),
                              ],
                            ),
                            Transform.scale(
                              scaleX: 0.8,
                              scaleY: 0.8,
                              child: Switch.adaptive(
                                  value: themeProvider.isLightMode,
                                  activeColor: HexColor("#DF8D2E"),
                                  onChanged: (value){

                                    final provider=Provider.of<ThemeProvider>(context,listen: false);
                                    provider.toggleTheme(value);
                                  }

                              ),
                            )

                          ],
                        ),

                      ),
                    ),


                ],
              ),
                  ),
            ],
          ),
        ),
      ),

    );
  }
}
