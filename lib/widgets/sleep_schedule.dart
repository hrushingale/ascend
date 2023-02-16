import 'package:ascend/data/fonts.dart';
import 'package:ascend/provider/sleep_schedule_provider.dart';
import 'package:ascend/screens/wakeup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';

import '../screens/sleep_screen.dart';

class SleepSchedule extends StatefulWidget {
  SleepSchedule({Key? key}) : super(key: key);

  @override
  State<SleepSchedule> createState() => _SleepScheduleState();
}

class _SleepScheduleState extends State<SleepSchedule> {


  TimeOfDay? sleepTime;
  TimeOfDay? wakeUpTime;
  int? wakeUpFormat,sleepFormat;

  void fetchTime() async{
    final box=await Hive.openBox('timeDetails');
    sleepTime=TimeOfDay(hour: box.get('sleepHour'), minute: box.get('sleepMinutes'));
    wakeUpTime=TimeOfDay(hour: box.get('wakeUpHour'), minute: box.get('wakeUpMinutes'));
    wakeUpFormat=box.get('wakeUpFormat');
    sleepFormat=box.get('sleepFormat');
    print('timefetched');
    setState(() {

    });



  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchTime();


  }

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.transparent,
          border: Border.all(color: HexColor("#D16835"),width: 2)

      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Text("Default sleep schedule",
            style: TextStyle(
              fontFamily: bold,
                // fontWeight: FontWeight.w600,
                fontSize: 16,
                // color: HexColor("#DADADA")
            ),
          ),

          (sleepTime!=null&&wakeUpTime!=null)?Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                GestureDetector(
                    onTap: (){

                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(

                          create: (context)=>SleepScheduleProvider(),
                          child: WakeUpScreen(wakeUpStrict: true))));




                    },

                    child: timeBlock(wakeUpTime!, Icons.wb_twighlight,context)

                ),
                GestureDetector(

                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(

                          create: (context)=>SleepScheduleProvider(),
                          child: SleepScreen(sleepStrict: true))));






                    },

                    child: timeBlock(sleepTime!, Icons.hotel,context)


                ),



              ],


            ),
          ):Center(child: CircularProgressIndicator(color: HexColor("#D16835"),),),


        ],


      ),


    );
  }

  Widget timeBlock(TimeOfDay time,IconData iconData,BuildContext context)=>Row(
    children: [
      Icon(iconData,color: HexColor("#DF8D2E"),),
      SizedBox(width: 10,),
      Column(
        children: [
          Text(

            MaterialLocalizations.of(context).formatTimeOfDay(time),
            style: TextStyle(
              fontFamily: semiBold,
              // fontWeight: FontWeight.w600,
              fontSize: 14,

              height: 2,

              // color: Colors.transparent,
              // decorationThickness: 3,
              // decoration: TextDecoration.underline,
              // decorationColor: HexColor("#DF8D2E"),


            ),
          ),
          SizedBox(width: 3,),
          Container(
            width: 55,
            height: 3,
            decoration: BoxDecoration(
                color: HexColor("#DF8D2E")
            ),

          )
        ],
      ),

    ],
  );

}
