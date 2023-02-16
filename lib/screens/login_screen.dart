import 'package:ascend/provider/google_sign_in.dart';
import 'package:ascend/provider/sleep_schedule_provider.dart';
import 'package:ascend/screens/wakeup_screen.dart';
import 'package:ascend/widgets/sign_up_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/log_in_widget.dart';


class LoginScreen extends StatelessWidget {

  const LoginScreen({Key? key}) : super(key: key);
  static const route='/login';

  Future fetchPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final guest = prefs.getBool('guest')??false;
    print("guest pref:"+guest.toString());
    return guest;
  }

  @override
  Widget build(BuildContext context) {

    return FutureBuilder(
        future: fetchPrefs(),
    builder: (BuildContext context,AsyncSnapshot<dynamic> snapshot){
    if(snapshot.data==false){
      return Scaffold(

        body: StreamBuilder(

          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context,snapshot){

            if(snapshot.connectionState==ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }
            else if (snapshot.hasData){
              return ChangeNotifierProvider(
                  create: (context)=>SleepScheduleProvider(),
                  child: WakeUpScreen(wakeUpStrict: false,)

              );
            }
            else if (snapshot.hasError){
              return Center(child: Text('Something Went Wrong'),);
            }
            else{
              return SignUpWidget();
            }




          },




        ),
      );



    } else{
      return ChangeNotifierProvider(
          create: (context)=>SleepScheduleProvider(),
          child: WakeUpScreen(wakeUpStrict: false,)

      );
    }
    }


    );

    //
    // return Scaffold(
    //
    //   body: StreamBuilder(
    //
    //     stream: FirebaseAuth.instance.authStateChanges(),
    //       builder: (context,snapshot){
    //
    //       if(snapshot.connectionState==ConnectionState.waiting){
    //         return Center(child: CircularProgressIndicator(),);
    //       }
    //       else if (snapshot.hasData){
    //         return ChangeNotifierProvider(
    //           create: (context)=>SleepScheduleProvider(),
    //             child: WakeUpScreen(wakeUpStrict: false,)
    //
    //         );
    //       }
    //       else if (snapshot.hasError){
    //         return Center(child: Text('Something Went Wrong'),);
    //       }
    //       else{
    //         return SignUpWidget();
    //       }
    //
    //
    //
    //
    //       },
    //
    //
    //
    //
    //   ),
    // );
  }
}
