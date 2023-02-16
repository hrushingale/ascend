

import 'package:ascend/model/habit_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import '../model/Boxes.dart';

class HabitTaskProvider extends ChangeNotifier{
  TextEditingController name=TextEditingController();
  int categoryIndex=-1;
  int repeatIndex=-1;
  DateFormat dayName=DateFormat("EEEE");

  DateTime startDate=DateTime.now();
  DateTime endDate=DateTime.now();

  List<String> weekly=[];

  void setTappedIndex(int value,String type){
    if(type=="category"){
      categoryIndex=value;
    }
    else{
      repeatIndex=value;
    }
    notifyListeners();

  }

  void updateWeekly(int index){

    switch(index){
      case 0:
        if(!weekly.contains('Monday')){

          weekly.add("Monday");
        }
        else{
          weekly.remove("Monday");
        }
        break;

      case 1:
        if(!weekly.contains('Tuesday')){

          weekly.add("Tuesday");
        }
        else{
          weekly.remove("Tuesday");
        }
        break;


      case 2:
        if(!weekly.contains('Wednesday')){

          weekly.add("Wednesday");
        }
        else{
          weekly.remove("Wednesday");
        }
        break;

      case 3:
        if(!weekly.contains('Thursday')){

          weekly.add("Thursday");
        }
        else{
          weekly.remove("Thursday");
        }
        break;

      case 4:
        if(!weekly.contains('Friday')){

          weekly.add("Friday");
        }
        else{
          weekly.remove("Friday");
        }
        break;

      case 5:
        if(!weekly.contains('Saturday')){

          weekly.add("Saturday");
        }
        else{
          weekly.remove("Saturday");
        }
        break;

      case 6:
        if(!weekly.contains('Sunday')){

          weekly.add("Sunday");
        }
        else{
          weekly.remove("Sunday");
        }
        break;



    }
    print(weekly);
    notifyListeners();



  }

  Future<void> changeStartDate(BuildContext context) async {
    final box=await Hive.openBox('timeDetails');
    DateTime initial=box.get('initialDate');
    DateTime? selectedDate=await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate:initial,
        lastDate: DateTime(2032,12,31)
    );
    if(selectedDate!=null){
      startDate=selectedDate;
    }
    else{
      startDate=DateTime.now();
    }
    notifyListeners();
  }

  Future<void> changeEndDate(BuildContext context) async {
    final box=await Hive.openBox('timeDetails');
    DateTime initial=box.get('initialDate');
    DateTime? selectedDate=await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate:initial,
        lastDate: DateTime(2032,12,31)
    );
    if(selectedDate!=null){
      endDate=selectedDate;
    }
    else{
      endDate=DateTime.now();
    }
    notifyListeners();
  }

  void addHabitToHive() async {
    final box=Boxes.getTasksAndHabits();

    // HabitData habitData=HabitData()
    //   ..title=name.text
    //   ..weekly=weekly
    //   ..endDate=endDate
    //   ..startDate=startDate
    //   ..category=categoryIndex
    //   ..repeats=repeatIndex
    //   ..dateCreated=DateTime.now();
    //
    // box.add(habitData);



    // print(endDate.compareTo(endDate));
    DateTime tempDate=DateTime(
      startDate.year,
      startDate.month,
      startDate.day
    );
    int i=0;
    print("repeats:"+repeatIndex.toString());

    switch(repeatIndex){
      case 3:
        while(tempDate!=DateTime(endDate.year,endDate.month,endDate.day).add(Duration(days: 1))){
          HabitData habitData=HabitData()
            ..title=name.text
            ..weekly=weekly
            ..endDate=endDate
            ..startDate=startDate
            ..category=categoryIndex
            ..repeats=repeatIndex
            ..dateCreated=tempDate;

          box.add(habitData);
          i++;
          tempDate=tempDate.add(Duration(days: 1));
          print("added"+i.toString());


        }
        break;



      case 4:
        while(tempDate!=DateTime(endDate.year,endDate.month,endDate.day).add(Duration(days: 1))){

          if(weekly.contains(dayName.format(tempDate))){
            HabitData habitData=HabitData()
              ..title=name.text
              ..weekly=weekly
              ..endDate=endDate
              ..startDate=startDate
              ..category=categoryIndex
              ..repeats=repeatIndex
              ..dateCreated=tempDate;

            box.add(habitData);
          }


          i++;
          tempDate=tempDate.add(Duration(days: 1));
          print("added"+i.toString());


        }
        break;


    }








    print("habit added to DB");
    notifyListeners();



  }


  void addTaskToHive() async {
    final box=Boxes.getTasksAndHabits();
    HabitData habitData=HabitData()
      ..title=name.text
      ..weekly=weekly
      ..endDate=endDate
      ..startDate=startDate
      ..category=categoryIndex
      ..repeats=repeatIndex
      ..dateCreated=startDate;

    box.add(habitData);


    print("task added to DB");
    notifyListeners();



  }


}