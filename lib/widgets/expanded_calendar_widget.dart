import 'package:ascend/data/fonts.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../model/Boxes.dart';
import 'dart:math';
import 'package:hexcolor/hexcolor.dart';

class ExpandedCalendarWidget extends StatefulWidget {
  String habit;
  ExpandedCalendarWidget({Key? key,required this.habit}) : super(key: key);

  @override
  State<ExpandedCalendarWidget> createState() => _ExpandedCalendarWidgetState();
}

class _ExpandedCalendarWidgetState extends State<ExpandedCalendarWidget> {
  DateTime initial=DateTime.now();
  DateTime last=DateTime.now();
  DateFormat dateFormat=DateFormat('dd MMM yyy');
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDates();
    if(completedDates.isNotEmpty){

      calculateStreak();
      calculateMissedDates();
    }
  }

  int missedDates=0;

  int bestStreak=0;
  List<String> completed=[];
  List<DateTime> completedDates=[];
  void getDates(){

    final box=Boxes.getTasksAndHabits();
    final elements=box.values.where((element) => element.title==widget.habit);
    initial=elements.first.startDate;
    last=elements.first.endDate;
    final dates=elements.where((element) => element.completed==true);

    dates.forEach((element) {

      completed.add(dateFormat.format(element.dateCreated));
      completedDates.add(element.dateCreated);


    });


    print("initial date:"+initial.toString());    print("last date:"+last.toString());
    print(completed);
    setState(() {

    });
  }
  List<int> streakCounts=[];

  void calculateMissedDates(){
    DateTime today=DateTime.now();
    DateTime temp=initial;
    while(dateFormat.format(temp)!=dateFormat.format(today)){

      if(!completed.contains(dateFormat.format(temp))){
        missedDates++;
      }
      temp=temp.add(Duration(days: 1));
    }
    setState(() {

    });


  }

  void calculateStreak(){
    int streakCount=1;

    DateTime temp=completedDates.first;
    for (var value in completedDates) {

      if(value!=completedDates.first){
        print("for value:"+value.toString());
        print("for temp:"+temp.toString());

        if(value.difference(temp).inDays==1){
          print("difference:"+value.difference(temp).toString());
          streakCount++;
          print("streak continued");
        }
        else{
          print("streak broken");
          streakCounts.add(streakCount);
          streakCount=1;
        }
        temp=value;


      }
      if(value==completedDates.last){
        streakCounts.add(streakCount);

      }







    }
    print(streakCounts);
    streakCounts.sort((a, b) { return a.compareTo(b); });
    setState(() {

    });

  }



  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
        width: MediaQuery.of(context).size.width*0.8,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.primaryContainer
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            Center(
              child: Text(widget.habit,
              style: TextStyle(
                fontFamily: bold,
                fontSize: 20

              ),

              ),
            ),
            Card(
              elevation: 0,
              color: Theme.of(context).colorScheme.primaryContainer,
              child: TableCalendar(

                // enabledDayPredicate: (day) => day.isBefore(habit.endDate.add(Duration(days: 1)))&&day.isAfter(habit.startDate),

                calendarBuilders: CalendarBuilders(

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
                calendarFormat: CalendarFormat.month,
                headerVisible: true,
                startingDayOfWeek: StartingDayOfWeek.sunday,
                availableGestures: AvailableGestures.all,
                availableCalendarFormats: const {CalendarFormat.month: ''},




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

                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleTextStyle: TextStyle(
                    fontFamily: semiBold,
                    fontSize: 16
                  ),
                  titleCentered: true,
                  leftChevronIcon: Icon(Icons.chevron_left,size: 20,),
                  rightChevronIcon: Icon(Icons.chevron_right,size: 20,),

                ),

                calendarStyle: CalendarStyle(
                  outsideDaysVisible: false,
                  disabledTextStyle: TextStyle(
                      fontFamily: medium,
                      fontSize: 10,
                      color: Colors.grey
                  ),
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
                      color: HexColor("34B233")
                  ),
                  selectedTextStyle:
                  TextStyle(
                      fontFamily: semiBold,
                      fontSize: 10,
                      color: HexColor("#191927")),
                  isTodayHighlighted: false,
                  outsideTextStyle: TextStyle(
                      fontFamily: semiBold,
                      fontSize: 12,
                      color: HexColor("#F8F8F8")
                  ),
                  outsideDecoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: HexColor("#191927"),

                  ),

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
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text("Records",
              style: TextStyle(
                fontFamily: semiBold,
                fontSize: 16
              ),

              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20,right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  recordWidget("Number of times\nhabit is done", completed.length.toString()+"/"+last.difference(initial.subtract(Duration(days: 2))).inDays.toString()),

                  recordWidget("Number of times\nhabit is missed", missedDates.toString())



                ],

              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  recordWidget("Current streak",(completed.contains(dateFormat.format(DateTime.now())))?streakCounts.last.toString():0.toString()),
                  recordWidget("Best streak",streakCounts.isNotEmpty?streakCounts.last.toString():0.toString()),




                ],

              ),
            ),





          ],
        ),
      )

      ]
      ,
    );
  }
  Widget recordWidget(String label, String record)=>Container(
    width: 120,
    height: 70,
    decoration: BoxDecoration(
        color: HexColor("#DF8D2E"),
        borderRadius: BorderRadius.circular(10)
    ),
    alignment: Alignment.center,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: TextStyle(
              fontFamily: semiBold,
              fontSize: 12
          ),
          textAlign: TextAlign.center,


        ),
        SizedBox(height: 5,),
        Text(
          record,
          style: TextStyle(
              fontFamily: semiBold,
              fontSize: 16
          ),


        )
      ],
    ),



  );
}
