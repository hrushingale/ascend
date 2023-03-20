

import 'package:ascend/model/Boxes.dart';
import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';

class CalendarWidgetProvider extends ChangeNotifier{

  CalendarWidgetProvider(){
    fetchInitialDate();
  }


  DateTime initial=DateTime.now();

  Future<void> fetchInitialDate() async {
    final box=await Hive.openBox('timeDetails');
    initial=box.get('initialDate');

  }



  List<DateTime> dates=[];








}