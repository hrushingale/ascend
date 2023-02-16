
import 'package:ascend/data/dummy_data.dart';
import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/sleep_schedule_data.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:intl/intl.dart';

class SleepTimingsChart extends StatefulWidget {
  SleepTimingsChart({Key? key}) : super(key: key);

  @override
  State<SleepTimingsChart> createState() => _SleepTimingsChartState();
}

class _SleepTimingsChartState extends State<SleepTimingsChart> {
  DateFormat dayFormat=DateFormat('EEE');


  DateTime tappedDate=DateTime.now();

  DateFormat dateFormat=DateFormat('dd MMM yyyy');

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      // height: 300,
      decoration: BoxDecoration(
        border: Border.all(),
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
          Container(
            height: 220,
            child: ListView.builder(

              itemCount: sleepScheduleDummy.length,
                physics: BouncingScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,


                itemBuilder: (context,index){
                final candle=sleepScheduleDummy[index];
                return dayCandle(candle,context);


            }),
          )
        ],
      ),

    );
  }

  Widget dayCandle(SleepScheduleData data,BuildContext context)=>
      Padding(
        padding: const EdgeInsets.only(left: 10,bottom: 10),
        child: Column(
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
                        print(data.sleepTime!.subtract(Duration(days: 1))?.difference(data.wakeUpTime!).inHours);

                        print(data.wakeUpTime!.hour-6);

                        setState(() {
                          tappedDate=data.dateTime;
                        });
                      },
                      child: Container(
                        width: 12,
                        height: (data.sleepTime!.subtract(Duration(days: 1))?.difference(data.wakeUpTime!).inHours)!*7*-1,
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
                  color: HexColor("#191927")

              ),)
          ],
        ),
      );
}



