
import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:ascend/model/history_data.dart';
import 'package:ascend/provider/CalendarWidgetProvider.dart';
import 'package:ascend/screens/settings_screen.dart';
import 'package:ascend/widgets/calendar_widget.dart';
import 'package:ascend/widgets/history_data_widget.dart';
import 'package:ascend/widgets/profile_widget.dart';
import 'package:ascend/widgets/sleep_timings_chart.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import '../model/Boxes.dart';
import '../widgets/expanded_calendar_widget.dart';


class ProfileScreen extends StatefulWidget {
  ProfileScreen({Key? key}) : super(key: key);
  static const route='/profile';

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  bool extendHistory=false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       // HexColor("#191927"),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children:[


            SingleChildScrollView(
              child: Column(
                children: [

                  SizedBox(height: 220,),


                  Padding(
                    padding: const EdgeInsets.only(left: 20.0,right: 20,top: 20),
                    child: SleepTimingsChart(),
                  ),
                  ValueListenableBuilder<Box<HabitData>>(
                      valueListenable: Boxes.getTasksAndHabits().listenable(),
                      builder: (context,box,_){

                        List<String> elements=[];



                        final habits=box.values.toList().cast<HabitData>();
                        habits.forEach((element) {
                          if(!elements.contains(element.title)){
                            elements.add(element.title);
                            print("added :"+element.title);
                          }
                          // print("length of elements:"+elements.length.toString());
                        });
                        // final elements=Set.of(habits).toList();
                        // final elements=habits.toList();
                        print("habits length:"+habits.length.toString());
                        print("elements length:"+elements.length.toString());

                        return Padding(
                          padding: EdgeInsets.all(20),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              // border: Border.all()
                            ),
                            child: ListView.builder(

                              itemCount: elements.length,
                                shrinkWrap: true,
                                physics: BouncingScrollPhysics(),
                                itemBuilder: (context,index){
                                final habit=elements[index];

                                return Padding(
                                  padding: const EdgeInsets.only(top: 30),
                                  child: ChangeNotifierProvider(

                                    create: (_)=>CalendarWidgetProvider(),


                                      child: CalendarWidget(habit: habit)

                                  )
                                  ,
                                );



                            }),
                          ),
                        );





                      }



                  ),
                  ValueListenableBuilder<Box<HistoryData>>(
                      valueListenable: Boxes.getHistoryData().listenable(),
                      builder: (context,box,_){





                        final data=box.values.toList().cast<HistoryData>();


                        return Padding(
                          padding: EdgeInsets.all(20),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              // color: HexColor("#2C2C2C"),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer)
                            ),
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text("Activity history",

                                      style: TextStyle(
                                        fontFamily: semiBold,
                                        fontSize: 20,
                                      ),
                                    ),
                                    (data.length==0)?Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Center(
                                        child: Text(
                                          "No recent activity history",
                                          style: TextStyle(
                                            fontFamily: semiBold,
                                            fontSize: 14,
                                            color: Theme.of(context).colorScheme.onPrimaryContainer
                                          ),
                                        ),
                                      ),
                                    ):Container(
                                      height: data.length<4?data.length*80:(extendHistory==true)?data.length*80:330,
                                      child: ListView.builder(

                                          itemCount: data.length,
                                          shrinkWrap: true,
                                          physics: BouncingScrollPhysics(),
                                          itemBuilder: (context,index){
                                            final history=data[index];

                                            return Padding(
                                              padding: const EdgeInsets.only(top: 20),
                                              child: HistoryDataWidget(historyData: history)
                                              ,
                                            );



                                          }),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20,),

                                (data.length>4)?Center(
                                  child: Container(
                                    width: MediaQuery.of(context).size.width*0.5,
                                    height: 33,
                                    child: ElevatedButton(
                                        onPressed: (){
                                          setState(() {
                                            extendHistory=!extendHistory;
                                          });

                                    },
                                        style: ElevatedButton.styleFrom(
                                          primary: HexColor("#DF8D2E"),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20)
                                          )
                                        ),
                                        child: Text(extendHistory?"Minimize history":"View full history",
                                        style: TextStyle(
                                          fontFamily: bold,
                                          fontSize: 12,
                                          color: HexColor("#E9E9F7")
                                        ),

                                        )
                                    ),
                                  ),
                                ):Container()
                              ],
                            ),
                          ),
                        );





                      }



                  ),



                  SizedBox(height: 100,)
                ],
              ),
            ),
            Positioned(
                top: -50,
                left: 0,
                child: SvgPicture.asset('images/profile/cover.svg')),

            Positioned(
              top: 20,
              child: ProfileWidget(),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,

                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: HexColor("#DADADA"))
                    ),
                    child:
                    GestureDetector(

                        onTap: (){
                          Navigator.pushNamed(context, SettingsScreen.route);
                        },
                        child: Icon(Icons.settings,color: HexColor("#DADADA"),)),



                  )



                ],
              ),
            ),
          ],
        ),
      ),


    );
  }
}
