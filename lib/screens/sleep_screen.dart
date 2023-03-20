import 'package:ascend/main.dart';
import 'package:ascend/provider/sleep_schedule_provider.dart';
import 'package:ascend/screens/login_screen.dart';
import 'package:ascend/screens/settings_screen.dart';
import 'package:ascend/screens/subscription_screen.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/fonts.dart';
import '../widgets/log_in_widget.dart';


class SleepScreen extends StatelessWidget {
  static const route='/sleep';
  SleepScreen({Key? key,required this.sleepStrict}) : super(key: key);

  bool sleepStrict;
//
//   @override
//   State<SleepScreen> createState() => _SleepScreenState();
// }
//
// class _SleepScreenState extends State<SleepScreen> with SingleTickerProviderStateMixin {
  List<String> time = [
    "AM","PM"
  ];
  // late AnimationController controller;
  //
  // late Animation<double> animation;
  //
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   controller=AnimationController(vsync: this,duration: Duration(seconds: 1, milliseconds: 200));
  //   animation=CurvedAnimation(parent: controller, curve: Curves.easeInOut);
  //
  //   controller.forward();
  //
  // }

  Future<bool> fetchPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final guest = prefs.getBool('subscriber')??false;
    print("guest pref:"+guest.toString());
    return guest;
  }

  @override
  Widget build(BuildContext context) {

    final sleepHour=context.watch<SleepScheduleProvider>().sleepHour;
    final sleepMinute=context.watch<SleepScheduleProvider>().sleepMinute;
    final timeFormat=context.watch<SleepScheduleProvider>().sleepFormat;
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,

          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                      "images/sleep_schedule/sleep.png"
                  ),
                  fit: BoxFit.cover
              )
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("When do you usually sleep?",
                    style: TextStyle(
                        fontFamily: bold,
                        fontSize: 20,
                        color: HexColor("#212121")
                    ),

                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      NumberPicker(
                        minValue: 1,
                        maxValue: 12,
                        itemCount: 5,
                        textStyle: TextStyle(
                          fontFamily: bold,
                          color: HexColor("#191927").withOpacity(0.5),
                          fontSize: 16,
                        ),
                        selectedTextStyle: TextStyle(
                            fontFamily: bold,
                            fontSize: 20,
                            color: HexColor("#191927")
                        ),


                        value: sleepHour!,
                        onChanged: (value){
                          context.read<SleepScheduleProvider>().setSleepHour(value);


                        },
                        decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(width: 2.0, color: HexColor("#212121")),
                              bottom: BorderSide(width: 2.0, color: HexColor("#212121")),
                            )
                        ),
                        textMapper: (value){

                          return value.padLeft(2,'0');
                        },



                      ),
                      SizedBox(width: 20,),

                      NumberPicker(
                        minValue: 0,
                        maxValue: 60,
                        itemCount: 5,
                        textStyle: TextStyle(
                          fontFamily: bold,
                          color: HexColor("#191927").withOpacity(0.5),
                          fontSize: 16,
                        ),
                        selectedTextStyle: TextStyle(
                            fontFamily: bold,
                            fontSize: 20,
                            color: HexColor("#191927")
                        ),
                        decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(width: 2.0, color: HexColor("#212121")),
                              bottom: BorderSide(width: 2.0, color: HexColor("#212121")),
                            )
                        ),


                        value: sleepMinute!,
                        onChanged: (value){
                          context.read<SleepScheduleProvider>().setSleepMinutes(value);

                        },
                        textMapper: (value){

                          return value.padLeft(2,'0');
                        },


                      ),
                      SizedBox(width: 20,),
                      Column(
                        mainAxisAlignment:MainAxisAlignment.center ,
                        children: [
                          GestureDetector(
                            onTap: (){
                              if(timeFormat==0){
                                context.read<SleepScheduleProvider>().setSleepFormat(1);
                              }
                              else{
                                context.read<SleepScheduleProvider>().setSleepFormat(0);

                              }


                            },
                            child: Container(
                              width: 50,
                              child: Center(
                                child: Text(
                                  (timeFormat==0)?time.first:time.last,
                                  style:
                                  GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 24,
                                      color: HexColor("#212121")
                                  )


                                  ,


                                ),
                              ),
                            ),
                          ),

                        ],
                      )


                    ],
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () async {
                        context.read<SleepScheduleProvider>().addTimeToHive('sleepHour', sleepHour,timeFormat!,context);
                        context.read<SleepScheduleProvider>().addTimeToHive('sleepMinutes', sleepMinute,timeFormat!,context);
                        if(sleepStrict){
                          Navigator.pop(context);
                          Navigator.popAndPushNamed(context, SettingsScreen.route);

                        }
                        else{
                          context.read<SleepScheduleProvider>().sharedPrefs();
                          if(await fetchPrefs()){
                            Navigator.pushNamed(context, LoginScreen.route);
                        }
                          else{
                            Navigator.pushNamed(context, SubscriptionScreen.route);


                          }
                        }


                      },
                      child: Text(sleepStrict?"Save":"Continue",
                        style: TextStyle(
                          fontFamily: bold,
                          color: HexColor("#E9E9F7"),
                          fontSize: 18,
                        ),



                      ),
                      style: ElevatedButton.styleFrom(
                          primary: HexColor("#DF8D2E"),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)
                          )
                      ),


                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),

    );
  }
}
