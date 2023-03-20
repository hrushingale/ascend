import 'dart:async';

import 'package:ascend/data/dummy_data.dart';
import 'package:ascend/model/Boxes.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:ascend/model/history_data.dart';
import 'package:ascend/model/music_data.dart';
import 'package:ascend/provider/google_sign_in.dart';
import 'package:ascend/provider/habit_task_provider.dart';
import 'package:ascend/provider/homescreen_provider.dart';
import 'package:ascend/provider/onboarding_provider.dart';
import 'package:ascend/provider/settings_provider.dart';
import 'package:ascend/provider/sleep_schedule_provider.dart';
import 'package:ascend/provider/subscription_provider.dart';
import 'package:ascend/provider/theme_provider.dart';
import 'package:ascend/screens/account_screen.dart';
import 'package:ascend/screens/activity_screen.dart';
import 'package:ascend/screens/bottom_nav_screen.dart';
import 'package:ascend/screens/completed_screen.dart';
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
import 'package:just_audio_background/just_audio_background.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'model/sleep_schedule_data.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Hive.initFlutter();

  Hive.registerAdapter(HabitDataAdapter());

  Hive.registerAdapter(MusicDataAdapter());

  Hive.registerAdapter(SleepScheduleDataAdapter());

  Hive.registerAdapter(HistoryDataAdapter());


  await Hive.openBox<HabitData>('tasks-habits');
  await Hive.openBox<MusicData>('music');
  await Hive.openBox<HistoryData>('history-data');
  await Hive.openBox<SleepScheduleData>('sleep-schedule');
  addDummyData();

  await JustAudioBackground.init(

    androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
    androidNotificationChannelName: 'Audio playback',



    androidNotificationOngoing: true,

  );

  runApp(const MyApp());
}

Future<void> addDummyData() async {
  final box=Boxes.getMusicData();
  if(box.values.isEmpty){
    musicData.forEach((element) {
      box.add(element);
    });
    print("dummy data added");
  }
  else{
    // box.deleteFromDisk();
    print("dummy data already present");
  }
}





StreamController<bool> refreshController=StreamController<bool>.broadcast();
StreamController<MusicData> musicController=StreamController<MusicData>.broadcast();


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
          initialRoute: OnboardingScreen.route,
          builder: (context,child){
            return MediaQuery(
              child: child!,
              data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
            );
          },

          onGenerateRoute: (value){
            switch(value.name){

              case AccountScreen.route:return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(

                create: (_)=>GoogleSignInProvider(),
                  child: AccountScreen())
              );

              case CompletedScreen.route:return MaterialPageRoute(builder: (context)=>CompletedScreen()




              );

              case ProfileScreen.route:return MaterialPageRoute(builder: (context)=>ProfileScreen()




              );

              case PlayerScreen.route:
                return MaterialPageRoute(builder: (context)=>PlayerScreen(


                  musicData: MusicData()
                    ..title="Song Title"
                    ..imageURL="images/playerscreen/player_bg.svg"
                    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92", habitData: null,
                )

                );


              case ExploreScreen.route:
                return MaterialPageRoute(builder: (context)=>ExploreScreen()

                );

              case BottomNav.route:
                return MaterialPageRoute(builder: (context)=>MultiProvider(
                  providers: [
                    ChangeNotifierProvider(
                      create: (context)=>HomeScreenProvider(),



                    ),
                    ChangeNotifierProvider(
                      create: (context)=>HabitTaskProvider(),



                    ),
                  ],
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
                    child: SubscriptionScreen(registration: true,))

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
