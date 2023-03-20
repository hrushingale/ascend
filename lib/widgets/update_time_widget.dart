import 'package:ascend/main.dart';
import 'package:ascend/provider/homescreen_provider.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:provider/provider.dart';

import '../data/fonts.dart';
import '../functions.dart';
import '../model/Boxes.dart';
import '../screens/onboarding_screen.dart';


class UpdateTimeWidget extends StatefulWidget {
  TimeOfDay timeOfDay;
  bool wakeUp;

  UpdateTimeWidget({Key? key,required this.wakeUp,required this.timeOfDay}) : super(key: key);

  @override
  State<UpdateTimeWidget> createState() => _UpdateTimeWidgetState();
}

class _UpdateTimeWidgetState extends State<UpdateTimeWidget> {

  late int hour,minute;
  int timeFormat=0;
  DateTime today=DateTime.now();

  void updateTime(DateTime dateTime){
    final box=Boxes.getScheduleData();
    final elements=box.values.where((element) => isSameDay(element.dateTime, dateTime));
    print(elements.length);

  }

  void updateValue(){
    final box=Boxes.getScheduleData();
    final elements=box.values.where((element) => isSameDay(element.dateTime, DateTime.now()));

    if(timeFormat==0){
      if(hour==12){
        hour=0;
      }

    }
    else{
      hour=hour+12;

    }

    DateTime newDateTime=DateTime(today.year,today.month,today.day,hour,minute);
    if(widget.wakeUp){
      elements.first.wakeUpTime=newDateTime;

    }
    else{
      elements.first.sleepTime=newDateTime;
    }

    elements.first.save();
    refreshController.add(true);
    print("time updated");


  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if(widget.timeOfDay.hour>12){
      hour=widget.timeOfDay.hour-12;
      timeFormat=1;
    }
    else{
      hour=widget.timeOfDay.hour;
    }


    minute=widget.timeOfDay.minute;

  }




  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: 450,

        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
                image: AssetImage(
                    "images/sleep_schedule/wakeup.png"
                ),
                fit: BoxFit.fill
            )
        ),
        padding: EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text((widget.wakeUp)?"Update Wake Up Time":"Update Sleep Time",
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


                  value: hour,
                  onChanged: (value){
                    hour=value;
                    setState(() {

                    });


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


                  value: minute,
                  onChanged: (value){
                    minute=value;
                    setState(() {

                    });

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
                          timeFormat=1;
                        }
                        else{
                          timeFormat=0;
                        }
                        setState(() {

                        });



                      },
                      child: Container(
                        width: 50,
                        child: Center(
                          child: Text(
                            (timeFormat==0)?'AM':'PM',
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
            SizedBox(height: 20,),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 48,
              child: ElevatedButton(
                onPressed: (){
                  updateValue();
                  Navigator.pop(context);
                  Navigator.popAndPushNamed(context, OnboardingScreen.route);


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



      )
      ],
    );
  }
}
