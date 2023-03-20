

import 'dart:io';

import 'package:ascend/data/static_data.dart';
import 'package:ascend/model/Boxes.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:ascend/model/history_data.dart';
import 'package:ascend/model/music_data.dart';
import 'package:ascend/model/sleep_schedule_data.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../functions.dart';

class HomeScreenProvider extends ChangeNotifier{

  DateTime chosenDate=DateTime.now();
  DateFormat dateFormat=DateFormat("dd-MMM-yyyy");
  int page=0;
  int wakeUpHour=7,wakeUpMinute=0,sleepHour=22,sleepMinute=0;

  TimeOfDay wakeUpTime=TimeOfDay(hour: 07, minute: 00);

  TimeOfDay sleepTime=TimeOfDay(hour: 22, minute: 00);
  bool state=false;
  HomeScreenProvider(){
    print("first time constructor print");
    addDateToDB(chosenDate);
    dailyTasksAndHabits(chosenDate);
  }


  void addToHistory(MusicData? musicData,HabitData? habitData){
    final box=Boxes.getHistoryData();
    HistoryData historyData=HistoryData()
    ..musicData=musicData
    ..habitData=habitData
    ..dateTime=DateTime.now();

    box.add(historyData);
    print("added to history data");




  }


  void addDateToDB(DateTime dateTime)async{
    final box=Boxes.getScheduleData();

    print(dateFormat.format(dateTime));

    print("box values:"+box.values.length.toString());


    final elements=box.values.where((element) => isSameDay(element.dateTime, dateTime));
    print(elements.length);
    if(elements.length==0){



      final box1=await Hive.openBox('timeDetails');
      wakeUpHour=box1.get('wakeUpHour')??7;
      wakeUpMinute=box1.get('wakeUpMinutes')??0;
      sleepHour=box1.get('sleepHour')??10;
      sleepMinute=box1.get('sleepMinutes')??0;


      SleepScheduleData sleepScheduleData=SleepScheduleData()
      ..dateTime=dateTime
      ..wakeUpTime=DateTime(dateTime.year,dateTime.month,dateTime.day,wakeUpHour,wakeUpMinute)
      ..sleepTime=DateTime(dateTime.year,dateTime.month,dateTime.day,sleepHour,sleepMinute).subtract(Duration(days: 1));
      
      box.add(sleepScheduleData);

      wakeUpTime=TimeOfDay(hour: wakeUpHour, minute: wakeUpMinute);
      sleepTime=TimeOfDay(hour: sleepHour, minute: sleepMinute);
      print("wakeUp:"+wakeUpTime.toString());
      print("sleep:"+sleepTime.toString());
      print("schedule data added");
      print(sleepScheduleData.dateTime);
      print(sleepScheduleData.wakeUpTime);
      print(sleepScheduleData.sleepTime);







    }
    else{

      print("schedule data already present");
      wakeUpTime=TimeOfDay(hour: elements.first.wakeUpTime!.hour, minute: elements.first.wakeUpTime!.minute);
      sleepTime=TimeOfDay(hour: elements.first.sleepTime!.hour, minute: elements.first.sleepTime!.minute);
      print("wakeUp:"+wakeUpTime.toString());
      print("sleep:"+sleepTime.toString());
    }

    state=true;

    notifyListeners();
  }
  int returnHourDifference(DateTime one,DateTime two){
    // int hours=DateTime(one.year,one.month,one.day,sleepTime.hour,sleepTime.minute).
    // difference(DateTime(two.year,two.month,two.day,wakeUpTime.hour,wakeUpTime.minute)).inHours;

    int minutes=DateTime(one.year,one.month,one.day,sleepTime.hour,sleepTime.minute).
    difference(DateTime(two.year,two.month,two.day,wakeUpTime.hour,wakeUpTime.minute)).inMinutes;
  print("minutes:"+minutes.toString());
    print("hour difference:"+(minutes/60).toString());
    print("minutes difference:"+(minutes%60).toString());
  // return 185;
    return (minutes<0)?minutes*-1:minutes;


  }
  void dailyTasksAndHabits(DateTime dateTime){
    final habitBox=Boxes.getTasksAndHabits();
    final elements=habitBox.values.where((element) => isSameDay(element.dateCreated, dateTime));
    if(elements.length==0){
      habitBox.add(morningMeditation..dateCreated=dateTime);
      habitBox.add(sleepJournal..dateCreated=dateTime);
      habitBox.add(focus..dateCreated=dateTime);
      habitBox.add(relax..dateCreated=dateTime);
      habitBox.add(sleep..dateCreated=dateTime);
      print("daily tasks and habits added");
    }
    else{
      final checkDailyElements=elements.where((element) => element.daily==1);
      if(checkDailyElements.isEmpty){
        habitBox.add(morningMeditation..dateCreated=dateTime);
        habitBox.add(sleepJournal..dateCreated=dateTime);
        habitBox.add(focus..dateCreated=dateTime);
        habitBox.add(relax..dateCreated=dateTime);
        habitBox.add(sleep..dateCreated=dateTime);
        print("daily tasks and habits added for days with new activity");
      }
      else{

        print("daily tasks already present");
      }

    }

  }

  void selectDate(BuildContext context)async{
    final box=await Hive.openBox('timeDetails');
    DateTime initial=box.get('initialDate');
    DateTime? selectedDate=await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate:initial,
        lastDate: DateTime(2032,12,31),
      builder: (context,child){
        return Theme(
          data: (Theme.of(context).brightness==Brightness.dark)?ThemeData().copyWith(
            colorScheme: ColorScheme.light(
              primary: HexColor("#D16835"),
              onPrimary: HexColor("#474747"),
              surface: HexColor("#D16835"),
              onSurface: Colors.white,



            ),
            dialogBackgroundColor: HexColor("#222222"),




          ):
          ThemeData().copyWith(
            colorScheme: ColorScheme.light(
              primary: HexColor("#D16835"),
              onPrimary: HexColor("#191927"),
              surface: HexColor("#D16835"),
              onSurface: HexColor("#191927"),



            ),
            dialogBackgroundColor: HexColor("#E9E9F7"),




          )

          ,
          child: child!,
        );
      }
    );
    if(selectedDate!=null){
      chosenDate=selectedDate;
      print(chosenDate);
      addDateToDB(chosenDate);
      dailyTasksAndHabits(chosenDate);
    }
    else{
      chosenDate=DateTime.now();
    }
    notifyListeners();
  }

  void setPage(int index){
    page=index;
    notifyListeners();
  }




}