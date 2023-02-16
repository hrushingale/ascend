import 'package:ascend/data/fonts.dart';
import 'package:ascend/provider/homescreen_provider.dart';
import 'package:ascend/provider/sleep_schedule_provider.dart';
import 'package:ascend/screens/bottom_nav_screen.dart';
import 'package:ascend/screens/login_screen.dart';
import 'package:ascend/screens/settings_screen.dart';
import 'package:ascend/screens/sleep_screen.dart';
import 'package:ascend/widgets/log_in_widget.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../main.dart';


class WakeUpScreen extends StatefulWidget {
  static const route='/wakeup';
  bool wakeUpStrict;
  WakeUpScreen({Key? key,required this.wakeUpStrict}) : super(key: key);

  @override
  State<WakeUpScreen> createState() => _WakeUpScreenState();
}

class _WakeUpScreenState extends State<WakeUpScreen> with TickerProviderStateMixin{
  List<String> time = [
    "AM","PM"
  ];

  Future fetchPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final onboardingStatus = prefs.getBool('timeSet')??false;
    print("time set pref:"+onboardingStatus.toString());
    return onboardingStatus;
  }

  late AnimationController controller;

  late Animation<double> animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller=AnimationController(vsync: this,duration: Duration(seconds: 1, milliseconds: 200));
    animation=CurvedAnimation(parent: controller, curve: Curves.easeInOut);

    controller.forward();

  }


  @override
  Widget build(BuildContext context) {

    final wakeUpHour=context.watch<SleepScheduleProvider>().wakeUpHour;
    final wakeUpMinute=context.watch<SleepScheduleProvider>().wakeUpMinute;
    final timeFormat=context.watch<SleepScheduleProvider>().wakeUpFormat;

    return FutureBuilder(
      future: fetchPrefs(),
      builder: (BuildContext context,AsyncSnapshot<dynamic> snapshot){

        if(snapshot.hasData){
          return (snapshot.data==false||widget.wakeUpStrict)?Scaffold(
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,

              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(
                          "images/sleep_schedule/wakeup.png"
                      ),
                      fit: BoxFit.fill
                  )
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("When do you usually wake up?",
                        style: TextStyle(
                          fontFamily: bold,
                            fontSize: 20,
                            color: HexColor("#212121")
                        ),

                      ),
                      ScaleTransition(
                        scale: animation,

                        child: Row(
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


                              value: wakeUpHour!,
                              onChanged: (value){
                                context.read<SleepScheduleProvider>().setWakeUpHour(value);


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


                              value: wakeUpMinute!,
                              onChanged: (value){
                                context.read<SleepScheduleProvider>().setWakeUpMinute(value);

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
                                      context.read<SleepScheduleProvider>().setWakeUpFormat(1);
                                    }
                                    else{
                                      context.read<SleepScheduleProvider>().setWakeUpFormat(0);

                                    }


                                  },
                                  child: Container(
                                    width: 50,
                                    child: Center(
                                      child: Text(
                                        (timeFormat==0)?time.first:time.last,
                                        style:
                                        TextStyle(
                                          fontFamily: bold,
                                            fontSize: 20,
                                            color: HexColor("#191927")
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
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: (){
                            context.read<SleepScheduleProvider>().addTimeToHive('wakeUpHour', wakeUpHour,timeFormat!,context);
                            context.read<SleepScheduleProvider>().addTimeToHive('wakeUpMinutes', wakeUpMinute,timeFormat!,context);

                            if(widget.wakeUpStrict){
                              Navigator.pop(context);
                              Navigator.popAndPushNamed(context, SettingsScreen.route);
                            }
                            else{

                              Navigator.pushNamed(context, SleepScreen.route);
                            }

                          },
                          child: Text("Continue",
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

          ):ChangeNotifierProvider(
            create: (context)=>HomeScreenProvider(),
              child: BottomNav())
          ;
        }
        else{
          return const Center(child: CircularProgressIndicator());
        }


      }

    );
  }
}
