import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SleepScheduleProvider extends ChangeNotifier{

  int? wakeUpHour=7,wakeUpMinute=30;
  int? wakeUpFormat=0;
  int? sleepHour=10,sleepMinute=30;
  int? sleepFormat=1;

  TimeOfDay? wakeUpTime;
  TimeOfDay? sleepTime;

  SleepScheduleProvider(){
    fetchTiming();
    print("fetched");

  }

  fetchTiming() async {
    final box=await Hive.openBox('timeDetails');
    wakeUpHour=box.get('wakeUpHour')??7;
    wakeUpMinute=box.get('wakeUpMinutes')??30;
    sleepHour=box.get('sleepHour')??10;
    sleepMinute=box.get('sleepMinutes')??30;
    wakeUpFormat=box.get('wakeUpFormat')??0;
    sleepFormat=box.get('sleepFormat')??1;
    if(wakeUpHour!>12){
      wakeUpHour=wakeUpHour!-12;
    }
    if(sleepHour!>12){
      sleepHour=sleepHour!-12;
    }


    notifyListeners();

  }



  void setWakeUpHour(int value){
    wakeUpHour=value;
    notifyListeners();

  }

  void setWakeUpMinute(int value){
    wakeUpMinute=value;
    notifyListeners();

  }
  void setSleepHour(int value){
    sleepHour=value;
    notifyListeners();

  }

  void setSleepMinutes(int value){
    sleepMinute=value;
    notifyListeners();

  }
  void setWakeUpFormat(int value){
    wakeUpFormat=value;

    if(value==1){
      print("time format changed to 24 hour");
    }
    else{

      print("time format changed to 12 hour");
    }
    notifyListeners();
  }

  void setSleepFormat(int value){
    sleepFormat=value;

    if(value==1){
      print("time format changed to 24 hour");
    }
    else{

      print("time format changed to 12 hour");
    }
    notifyListeners();
  }

  Future<void> addTimeToHive(String key, int time, int format,BuildContext context) async {
    final box=await Hive.openBox('timeDetails');
    if(key=="wakeUpHour"||key=="sleepHour"){
      if(format==0){
        if(time==12){
          time=0;
        }

      }
      else{
        time=time+12;

      }
      box.put(key, time);

    }
    else{
      box.put(key, time);

    }




    print(MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay(hour: 00, minute: 00)));





      print("$key"+time.toString());

      print("great success");


  }



  void sharedPrefs() async{
    final box=await Hive.openBox('timeDetails');

    box.put("initialDate", DateTime.now());


    print("initial date added");
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('timeSet', true);
  }





}