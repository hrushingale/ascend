

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';

class HomeScreenProvider extends ChangeNotifier{

  DateTime chosenDate=DateTime.now();

  int page=0;

  void selectDate(BuildContext context)async{
    final box=await Hive.openBox('timeDetails');
    DateTime initial=box.get('initialDate');
    DateTime? selectedDate=await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate:initial,
        lastDate: DateTime(2032,12,31)
    );
    if(selectedDate!=null){
      chosenDate=selectedDate;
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