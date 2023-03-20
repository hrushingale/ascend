import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/Boxes.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:ascend/provider/CalendarWidgetProvider.dart';
import 'package:ascend/widgets/expanded_calendar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../data/dummy_data.dart';

class CalendarWidget extends StatefulWidget {
  String habit;

  CalendarWidget({Key? key,required this.habit}) : super(key: key);

  @override
  State<CalendarWidget> createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {

  DateTime initial=DateTime.now();
  DateTime last=DateTime.now();
  DateFormat dateFormat=DateFormat('dd MMM yyy');
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDates();
  }

  List<String> completed=[];

  void getDates(){
    final box=Boxes.getTasksAndHabits();
    final elements=box.values.where((element) => element.title==widget.habit);


    initial=elements.first.dateCreated;
    last=elements.last.dateCreated;
    final dates=elements.where((element) => element.completed==true);

    dates.forEach((element) {

      completed.add(dateFormat.format(element.dateCreated));

    });
    print("habit name:"+widget.habit+" completed:"+completed.toString());
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.secondaryContainer

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(widget.habit,
            style: TextStyle(
              fontFamily: bold,
              fontSize: 16
            ),

            ),
          ),
          GestureDetector(
            onTap: (){
              showDialog(context: context, builder: (context)=>ExpandedCalendarWidget(habit: widget.habit));

            },
            child: TableCalendar(

              // enabledDayPredicate: (day) => day.isBefore(habit.endDate.add(Duration(days: 1)))&&day.isAfter(habit.startDate),

              calendarBuilders: CalendarBuilders(

                outsideBuilder: (context,date,events){
                  return Container(
                    width: 30,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: (completed.contains(dateFormat.format(date)))?HexColor("#34B233"):HexColor("#191927")
                    ),
                    child: Center(
                      child: Text(
                        date.day.toString(),
                        style: TextStyle(
                            fontFamily: semiBold,
                            fontSize: 12,
                            color: (completed.contains(dateFormat.format(date)))?HexColor("#191927"):HexColor("#F8F8F8")
                        ),
                      ),
                    ),



                  );

                },



                defaultBuilder: (context,date,events){
                  return Container(
                    width: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (completed.contains(dateFormat.format(date)))?HexColor("#34B233"):HexColor("#191927")
                    ),
                    child: Center(
                      child: Text(
                        date.day.toString(),
                        style: TextStyle(
                          fontFamily: semiBold,
                          fontSize: 12,
                          color: (completed.contains(dateFormat.format(date)))?HexColor("#191927"):HexColor("#F8F8F8")
                        ),
                      ),
                    ),



                  );
                }



              ),


                focusedDay: initial,
                firstDay: initial,
                lastDay: last,
              calendarFormat: CalendarFormat.week,
              shouldFillViewport: false,
              headerVisible: false,
              daysOfWeekStyle: DaysOfWeekStyle(
                weekendStyle: TextStyle(
                    fontFamily: medium,
                      fontSize: 10,
                    ),
                weekdayStyle: TextStyle(
                  fontFamily: medium,
                  fontSize: 10,
                ),
              ),

              calendarStyle: CalendarStyle(
                // disabledTextStyle: TextStyle(
                //   fontFamily: medium,
                //   fontSize: 10,
                //   color: Colors.grey
                // ),
                weekendTextStyle: TextStyle(
                  fontFamily: medium,
                  fontSize: 10,
                    color: HexColor("#F8F8F8")
                ),
                holidayTextStyle: TextStyle(
                  fontFamily: medium,
                  fontSize: 10,
                ),
                selectedDecoration: BoxDecoration(
                    shape: BoxShape.circle,
                  color: HexColor("#34B233")
                ),
                selectedTextStyle:
                    TextStyle(
                      fontFamily: semiBold,
                        fontSize: 10,
                        color: HexColor("#191927")),
                isTodayHighlighted: false,



                defaultTextStyle: TextStyle(
                  fontFamily: medium,
                  fontSize: 10,
                  color: HexColor("#F8F8F8")
                ),
                defaultDecoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: HexColor("#191927"),
                ),
                holidayDecoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: HexColor("#191927"),
                ),
                weekendDecoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: HexColor("#191927"),
                ),
              ),

            ),
          )
        ],
      ),

    );
  }
}
