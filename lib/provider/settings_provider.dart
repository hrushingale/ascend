
import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class SettingsProvider extends ChangeNotifier{
  bool notificationToggle=false;


  bool darkModeToggle=false;

  void sendToNotifications(){
    AppSettings.openNotificationSettings();
  }


  void setNotificationToggle(){
    notificationToggle=!notificationToggle;
    notifyListeners();
  }
  void setDarkModeToggle(){
    darkModeToggle=!darkModeToggle;
    notifyListeners();
  }

  Future<void> launchInBrowser(Uri url) async {

    print(url);
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  void shareApp(){
    Share.share('App Link: http://play.google.com/store/apps/details?id=com.tokn.ascend' );
  }

  void rateApp(){
    Share.share('App Link: https://focus.page.link/start' );
  }







  Future<void> launchEmail() async {
    final Uri params=Uri(
        scheme: 'mailto',
        path: 'support@tokntech.com',
        queryParameters: {
          'subject':'Query',
          'body':'Hi!'
        }
    );
    if(await canLaunchUrl(params)){
      await launchUrl(params);
    }
    else{
      print('Email launch failed');
    }

  }
}