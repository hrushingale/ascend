
import 'package:ascend/data/dummy_data.dart';
import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/sleep_schedule_data.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../model/Boxes.dart';

class SleepTimingsChart extends StatefulWidget {
  SleepTimingsChart({Key? key}) : super(key: key);

  @override
  State<SleepTimingsChart> createState() => _SleepTimingsChartState();
}

class _SleepTimingsChartState extends State<SleepTimingsChart> {
  DateFormat dayFormat=DateFormat('EEE');


  DateTime tappedDate=DateTime.now().subtract(Duration(days: 30));

  DateFormat dateFormat=DateFormat('dd MMM yyyy');

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      // height: 300,
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer),
        borderRadius: BorderRadius.circular(20)
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              "Sleep timings",
              style: TextStyle(
                fontFamily: bold,
                fontSize: 15
              ),
            ),
          ),
          ValueListenableBuilder<Box<SleepScheduleData>>(

            valueListenable: Boxes.getScheduleData().listenable(),

            builder: (context,box,_){

            final sleepData=box.values.where((element) => element.dateTime.isBefore(today)).toList().cast<SleepScheduleData>();

            sleepData.forEach((element) {
              print(element.wakeUpTime);
              print(element.sleepTime);
            });

            return Container(
              height: 220,
              child: ListView.builder(

                itemCount: sleepData.length,
                  physics: BouncingScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,


                  itemBuilder: (context,index){
                  final candle=sleepData[index];
                  return dayCandle(candle,context);


              }),
            );
            }
          ),
        ],
      ),

    );
  }

  Widget dayCandle(SleepScheduleData data,BuildContext context)=>
      Padding(
        padding: const EdgeInsets.only(left: 10,bottom: 10),

        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Column(
            children: [
              Container(
                height: 150,
                alignment: (data.wakeUpTime!.hour-6<3)?Alignment.topCenter:(
                    data.wakeUpTime!.hour-6>3&&data.wakeUpTime!.hour-6<5)?Alignment.center:Alignment.bottomCenter,

                child: SizedBox(
                  height: 120,
                  child: Column(
                    children: [
                      (dateFormat.format(data.dateTime)==dateFormat.format(tappedDate))?Text(
                          MaterialLocalizations.of(context).formatTimeOfDay(
                              TimeOfDay(hour: data.wakeUpTime!.hour, minute: data.wakeUpTime!.minute)),

                        style: TextStyle(
                          fontFamily: medium,
                            fontSize: 11,
                          color: HexColor("#DF8D2E")
                        ),
                      ):Container(),
                      SizedBox(height: 5,),
                      GestureDetector(

                        onTap: (){
                          print("sleep time differnece stats:"+
                              data.sleepTime!.difference(data.wakeUpTime!).inHours.toString());

                          print(data.wakeUpTime!.hour-6);

                          setState(() {
                            if(tappedDate!=data.dateTime){
                              tappedDate=data.dateTime;

                            }
                            else{

                              tappedDate=today.subtract(Duration(days: 30));
                            }
                          });
                        },
                        child: Container(
                          width: 12,
                          height: (data.sleepTime!.difference(data.wakeUpTime!).inHours)*7*-1,
                          decoration: BoxDecoration(
                              color: HexColor("#DF8D2E"),
                              borderRadius: BorderRadius.circular(20),
                            border: Border.all(color:

                            (dateFormat.format(data.dateTime)==dateFormat.format(tappedDate))?
                            HexColor("#663B08"):Colors.transparent


                            )
                          ),
                        ),
                      ),
                      SizedBox(height: 5,),

                      (dateFormat.format(data.dateTime)==dateFormat.format(tappedDate))?Text(
                        MaterialLocalizations.of(context).formatTimeOfDay(
                            TimeOfDay(hour: data.sleepTime!.hour, minute: data.sleepTime!.minute)),

                        style: TextStyle(
                            fontFamily: medium,
                            fontSize: 11,
                            color: HexColor("#DF8D2E")
                        ),
                      ):Container(),

                    ],
                  ),
                ),


              ),
              SizedBox(height: 10,),
              Text(dayFormat.format(data.dateTime)+"\n${data.dateTime.day}",
                textAlign: TextAlign.center,
                style: TextStyle(

                    fontFamily: medium,
                    fontSize: 14,
                    // color: HexColor("#E9E9F7")

                ),)
            ],
          ),
            (isSameDay(tappedDate, data.dateTime))?onTapContainer(data):Container()
          ],
        ),
      );


  Widget onTapContainer(SleepScheduleData data)=>Container(
    width: 92,
    height: 48,
    decoration: BoxDecoration(
      color: HexColor("#2C2C2C"),
      borderRadius: BorderRadius.circular(10)
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Sleep:"+
        MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay(hour: data.sleepTime!.hour, minute: data.sleepTime!.minute)),
          style: TextStyle(
              fontFamily: medium,
              fontSize: 10,
              color: HexColor("#E9E9F7")
          ),


        ),

        Text("Woke up:"+
            MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay(hour: data.wakeUpTime!.hour, minute: data.wakeUpTime!.minute)),

            style: TextStyle(
            fontFamily: medium,
            fontSize: 10,
            color: HexColor("#E9E9F7")
            ),
        ),
        Text(
              "${(data.sleepTime!.difference(data.wakeUpTime!).inHours*-1)} hrs",
          style: TextStyle(
            fontFamily: medium,
            fontSize: 10,
            color: HexColor("#E9E9F7")
          ),


        )


      ],
    ),
  );
}



