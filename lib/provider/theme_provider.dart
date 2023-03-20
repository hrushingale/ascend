import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';


class ThemeProvider extends ChangeNotifier{


  // HexColor textColor=HexColor("#FFFFFF");
  //
  // ThemeProvider(){
  //   if(themeMode==ThemeMode.dark){
  //     textColor=HexColor("#");
  //   }
  //   else{
  //
  //   }
  // }

  ThemeMode themeMode = ThemeMode.dark;


  bool get isLightMode=>themeMode==ThemeMode.light;

  void toggleTheme(bool isOn){
    print(isOn);
    themeMode=isOn?ThemeMode.light:ThemeMode.dark;
    print(themeMode);
    notifyListeners();

  }


}

class MyThemes{
  static final darkTheme=ThemeData(


      scaffoldBackgroundColor: HexColor("#191927"),
      colorScheme: ColorScheme.dark(
        primary: HexColor("#0B0B0B"),
        onPrimary: HexColor("#F8F8F8"),
        primaryContainer: HexColor("#191927"),
        onPrimaryContainer: HexColor("#E9E9F7"),
        secondaryContainer: HexColor("#2C2C2C"),
        onSecondaryContainer: HexColor("#E9E9F7"),
      tertiaryContainer: HexColor("#111111"),//BottomNav
      onTertiaryContainer: HexColor("#C0C0C0")



      // surface: Colors.pink,



    )
  );


  static final lightTheme=ThemeData(
      scaffoldBackgroundColor: HexColor("#FDFDFD"),



      colorScheme: ColorScheme.light(

        primary: HexColor("#E9E9F7"),
        onPrimary: HexColor("#191927"),
          // surface: Colors.blue,
          primaryContainer: HexColor("#FDFDFD"),
        onPrimaryContainer: HexColor("#191927"),
          secondaryContainer: HexColor("#F6F6F6"),
          onSecondaryContainer: HexColor("#191927"),
        tertiaryContainer: HexColor("#F6F6F6"),//bottomNav
        onTertiaryContainer:HexColor("#2D2727")



      )
  );
}