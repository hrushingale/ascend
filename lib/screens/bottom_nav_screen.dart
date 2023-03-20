import 'package:ascend/data/fonts.dart';
import 'package:ascend/main.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:ascend/provider/habit_task_provider.dart';
import 'package:ascend/provider/homescreen_provider.dart';
import 'package:ascend/screens/activity_screen.dart';
import 'package:ascend/screens/explore_screen.dart';
import 'package:ascend/screens/home_screen.dart';
import 'package:ascend/screens/profile_screen.dart';
import 'package:ascend/widgets/habit_task_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../model/Boxes.dart';
import '../widgets/slidable_widget.dart';

class BottomNav extends StatelessWidget {
  BottomNav({Key? key}) : super(key: key);
  static const route='/bottomnav';
  DateFormat day=DateFormat("EEEE");
  DateFormat month=DateFormat("MMMM");
  PageController pageController=PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    final chosenDate=context.watch<HomeScreenProvider>().chosenDate;
    final page=context.watch<HomeScreenProvider>().page;
    final habitTaskProvider = Provider.of<HabitTaskProvider>(context);

    return Scaffold(

      // resizeToAvoidBottomInset: false,




      // bottomNavigationBar: Container(
      //   height: 65,
      //   decoration: BoxDecoration(
      //
      //       // color: HexColor("#111111"),
      //     color: Colors.red,
      //     borderRadius: BorderRadius.only(topRight: Radius.circular(20),topLeft: Radius.circular(20))
      //   ),
      //   child: GNav(
      //     color: Colors.transparent,
      //
      //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //       selectedIndex: page,
      //       onTabChange: (value){
      //         pageController.animateToPage(
      //             value,
      //             duration: Duration(milliseconds: 300),
      //             curve: Curves.easeInOut
      //         );
      //         context.read<HomeScreenProvider>().setPage(value);
      //       },
      //       haptic: true,
      //
      //
      //       tabs: [
      //         GButton(
      //             icon: Icons.home,
      //           text: 'Home',
      //           iconColor: HexColor("#C0C0C0"),
      //           padding: EdgeInsets.all(10),
      //            HexColor("#232023"),
      //           textStyle: TextStyle(
      //             fontFamily: regular,
      //             fontSize: 12,
      //             color: HexColor("#EDE8EE"),
      //           ),
      //           gap: 8,
      //           iconActiveColor: HexColor("#FDFCFE"),
      //
      //         ),
      //
      //         GButton(
      //           icon: Icons.explore,
      //           text: 'Explore',
      //           iconColor: HexColor("#C0C0C0"),
      //           padding: EdgeInsets.all(10),
      //            HexColor("#232023"),
      //           textStyle: TextStyle(
      //               fontFamily: regular,
      //               fontSize: 12,
      //             color: HexColor("#EDE8EE"),
      //
      //           ),
      //           iconActiveColor: HexColor("#FDFCFE"),
      //           gap: 8,
      //         ),
      //
      //         GButton(
      //           icon: Icons.person,
      //           text: 'Profile',
      //           iconColor: HexColor("#C0C0C0"),
      //           padding: EdgeInsets.all(10),
      //            HexColor("#232023"),
      //           textStyle: TextStyle(
      //               fontFamily: regular,
      //               fontSize: 12,
      //             color: HexColor("#EDE8EE"),
      //
      //           ),
      //           gap: 8,
      //
      //           iconActiveColor: HexColor("#FDFCFE"),
      //         )
      //
      //
      //
      //       ]
      //
      //
      //   ),
      // ),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            PageView(

            onPageChanged: (index){
              context.read<HomeScreenProvider>().setPage(index);
              print(index);


            },
            controller: pageController,
            children: [

              HomeScreen(),

              ExploreScreen(),
              ProfileScreen()



            ],




          ),

            (page==0)?KeyboardVisibilityBuilder(
              builder: (context,isKeyboardVisible){
                return isKeyboardVisible?Container():Positioned(
                  bottom: 50,
                  child: Container(
                    // color: HexColor("#191927"),
                    height: 60,
                    width: MediaQuery.of(context).size.width,


                    child: ElevatedButton(
                      onPressed: (){

                        showModalBottomSheet<dynamic>(
                          isScrollControlled:true,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          context: context,
                          builder: (context)=>ChangeNotifierProvider(
                              create: (_)=>HabitTaskProvider(),
                              child: ActivityScreen()
                          ),

                        );

                      },
                      style: ElevatedButton.styleFrom(
                          primary: HexColor("#DF8D2E"),
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
                          )
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text(
                          "Add an activity",
                          style: TextStyle(
                              fontFamily: bold,
                              fontSize: 16
                          ),
                        ),
                      ),

                    ),
                  ),
                );
              },
            ):Container(),
            KeyboardVisibilityBuilder(
              builder: (context,isKeyboardVisible){
                return isKeyboardVisible?Container():Container(
                  height: 65,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.tertiaryContainer,

                      // color: HexColor("#111111"),
                      borderRadius: BorderRadius.only(topRight: Radius.circular(20),topLeft: Radius.circular(20))
                  ),
                  child: GNav(
                      color: Colors.transparent,

                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      selectedIndex: page,
                      onTabChange: (value){
                        pageController.animateToPage(
                            value,
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut
                        );
                        context.read<HomeScreenProvider>().setPage(value);
                      },
                      haptic: true,


                      tabs: [
                        GButton(
                          icon: Icons.home,
                          text: 'Home',
                          iconColor: Theme.of(context).colorScheme.onTertiaryContainer,
                          padding: EdgeInsets.all(10),
                          backgroundColor: HexColor("#DF8D2E").withOpacity(0.15),
                          textStyle: TextStyle(
                            fontFamily: regular,
                            fontSize: 12,
                            color: HexColor("#DF8D2E"),
                          ),
                          gap: 8,
                          iconActiveColor: HexColor("#DF8D2E"),

                        ),

                        GButton(
                          icon: Icons.explore,
                          text: 'Explore',
                          iconColor: Theme.of(context).colorScheme.onTertiaryContainer,
                          padding: EdgeInsets.all(10),
                          backgroundColor: HexColor("#DF8D2E").withOpacity(0.15),
                          textStyle: TextStyle(
                            fontFamily: regular,
                            fontSize: 12,
                            color: HexColor("#DF8D2E"),

                          ),
                          iconActiveColor: HexColor("#DF8D2E"),
                          gap: 8,
                        ),

                        GButton(
                          icon: Icons.person,
                          text: 'Profile',
                          iconColor: Theme.of(context).colorScheme.onTertiaryContainer,
                          padding: EdgeInsets.all(10),
                          backgroundColor: HexColor("#DF8D2E").withOpacity(0.15),
                          textStyle: TextStyle(
                            fontFamily: regular,
                            fontSize: 12,
                            color: HexColor("#DF8D2E"),

                          ),
                          gap: 8,

                          iconActiveColor: HexColor("#DF8D2E"),
                        )



                      ]


                  ),
                );
              },

            ),





          ],
        )


      ),

    );
  }
}
