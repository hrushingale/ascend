

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingProvider extends ChangeNotifier{

  int _page=0;

  int get getPage=>_page;

  void setPage(int value){
    _page=value;
    notifyListeners();
  }

  void sharedPrefs() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingStatus', true);
  }




}