import 'dart:async';

import 'package:ascend/model/habit_data.dart';
import 'package:ascend/model/music_data.dart';
import 'package:ascend/provider/google_sign_in.dart';
import 'package:ascend/provider/homescreen_provider.dart';
import 'package:ascend/provider/onboarding_provider.dart';
import 'package:ascend/provider/settings_provider.dart';
import 'package:ascend/provider/sleep_schedule_provider.dart';
import 'package:ascend/provider/subscription_provider.dart';
import 'package:ascend/provider/theme_provider.dart';
import 'package:ascend/screens/activity_screen.dart';
import 'package:ascend/screens/bottom_nav_screen.dart';
import 'package:ascend/screens/explore_screen.dart';
import 'package:ascend/screens/home_screen.dart';
import 'package:ascend/screens/login_screen.dart';
import 'package:ascend/screens/onboarding_screen.dart';
import 'package:ascend/screens/player_screen.dart';
import 'package:ascend/screens/profile_screen.dart';
import 'package:ascend/screens/settings_screen.dart';
import 'package:ascend/screens/sleep_screen.dart';
import 'package:ascend/screens/subscription_screen.dart';
import 'package:ascend/screens/wakeup_screen.dart';
import 'package:ascend/widgets/sign_up_widget.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Hive.initFlutter();

  Hive.registerAdapter(HabitDataAdapter());

  Hive.registerAdapter(MusicDataAdapter());
  await Hive.openBox<HabitData>('tasks-habits');
  await Hive.openBox<MusicData>('music');
  await Hive.openBox<MusicData>('favorites');

  runApp(const MyApp());
}





StreamController<bool> refreshController=StreamController<bool>.broadcast();



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=>ThemeProvider(),
      builder: (context,_){
        final themeProvider = Provider.of<ThemeProvider>(context);

        return MaterialApp(
          title: 'Flutter Demo',
          themeMode: themeProvider.themeMode,
          theme: MyThemes.lightTheme,
          darkTheme: MyThemes.darkTheme,
          initialRoute: ProfileScreen.route,

          onGenerateRoute: (value){
            switch(value.name){

              case ProfileScreen.route:return MaterialPageRoute(builder: (context)=>ProfileScreen()




              );

              case PlayerScreen.route:
                return MaterialPageRoute(builder: (context)=>PlayerScreen(


                  musicData: MusicData()
                    ..title="Song Title"
                    ..imageURL="images/playerscreen/player_bg.svg"
                    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",
                )

                );


              case ExploreScreen.route:
                return MaterialPageRoute(builder: (context)=>ExploreScreen()

                );

              case BottomNav.route:
                return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(
                  create: (context)=>HomeScreenProvider(),
                  child: BottomNav(),


                )

                );

              case HomeScreen.route:
                return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(
                  create: (context)=>HomeScreenProvider(),
                  child: HomeScreen(),


                )

                );

              case LoginScreen.route:
                return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(
                    create: (context)=>GoogleSignInProvider(),
                    child: LoginScreen())

                );

              case OnboardingScreen.route:
                return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(
                    create: (context)=>OnboardingProvider(),
                    child: OnboardingScreen())

                );

              case WakeUpScreen.route:
                return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(
                    create: (context)=>SleepScheduleProvider(),
                    child: WakeUpScreen(wakeUpStrict: false,))

                );

              case SleepScreen.route:
                return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(
                    create: (context)=>SleepScheduleProvider(),
                    child: SleepScreen(sleepStrict: false,))

                );

              case SubscriptionScreen.route:
                return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(
                    create: (context)=>SubscriptionProvider(),
                    child: SubscriptionScreen())

                );


              case ActivityScreen.route:
                return MaterialPageRoute(builder: (context)=>ActivityScreen()

                );


              case SettingsScreen.route:
                return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(

                    create: (_)=>SettingsProvider(),
                    child: SettingsScreen())

                );


              case SignUpWidget.route:
                return MaterialPageRoute(builder: (context)=>SignUpWidget()

                );

            }
          },
        );
      },
    );
  }
}
