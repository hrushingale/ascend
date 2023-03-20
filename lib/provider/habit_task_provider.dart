

import 'package:ascend/model/habit_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import '../data/static_data.dart';
import '../model/Boxes.dart';
import '../model/music_data.dart';

class HabitTaskProvider extends ChangeNotifier{
  TextEditingController name=TextEditingController();
  int categoryIndex=0;
  int repeatIndex=3;
  DateFormat dayName=DateFormat("EEEE");
  DateFormat dateFormat=DateFormat("dd MMM yyyy");
  MusicData? music;







  DateTime startDate=DateTime.now();
  DateTime endDate=DateTime.now();

  List<String> weekly=[];

  void setName(String value){
    name.text=value;
    notifyListeners();
  }




  void setTappedIndex(int value,String type){
    if(type=="category"){
      categoryIndex=value;
    }
    else{
      repeatIndex=value;
    }
    notifyListeners();

  }

  void setMusicData(MusicData musicData){
    music=musicData;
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
            ..musicData=((music!=null)?music : defaultMusic)!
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
              ..musicData=((music!=null)?music : defaultMusic)!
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


      case 5:
        while(tempDate.isBefore(DateTime(endDate.year,endDate.month,endDate.day).add(Duration(days: 1)))){
          HabitData habitData=HabitData()
            ..title=name.text
            ..weekly=weekly
            ..endDate=endDate
            ..startDate=startDate
            ..category=categoryIndex
            ..repeats=repeatIndex
            ..musicData=((music!=null)?music : defaultMusic)!
            ..dateCreated=tempDate;

          box.add(habitData);
          i++;
          print("added monthly"+i.toString());
          tempDate=DateTime(tempDate.year,tempDate.month+1,tempDate.day);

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
      ..repeats=-1
      ..musicData=((music!=null)?music : defaultMusic)!
    ..dateCreated=startDate;

    box.add(habitData);


    print("task added to DB");
    notifyListeners();



  }




}