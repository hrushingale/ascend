import 'package:ascend/screens/habit_task.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../data/fonts.dart';
import '../provider/habit_task_provider.dart';

class ActivityScreen extends StatelessWidget {
  static const route='/activity';

  const ActivityScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final habitProvider = Provider.of<HabitTaskProvider>(context);

    return Container(
      // backgroundColor: HexColor("#191927"),
      height: MediaQuery.of(context).size.height*0.4,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10)),
        color: Theme.of(context).colorScheme.primaryContainer
      ),

      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back,
                    // color: HexColor("#FBFBFB"),
                    size: 20,)),
              SizedBox(width: 10,),

              Text("Add an activity",
              style: TextStyle(
                fontFamily: extraBold,
                // fontWeight: FontWeight.w800,
                fontSize: 16,
                // color: HexColor("#FBFBFB")

              ),
              )


            ],
          ),
          SizedBox(height: 15,),
          GestureDetector(
            onTap: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (context)=>ListenableProvider.value(

                      value: habitProvider,
                      child: HabitTaskScreen(habit: true, edit: false,)))

              );
            },
            child: Stack(
              alignment: Alignment.center,

              children: [

                SvgPicture.asset(
                  "images/activity/regular_habit.svg",
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.fitWidth,
                ),
                Row(
                  children: [
                    SizedBox(width: 10,),

                    SvgPicture.asset("images/activity/habit.svg",
                        color: Theme.of(context).brightness==Brightness.light?HexColor("#E9E9F7"):HexColor("#2C2C2C")


                    ),
                    SizedBox(width: 10,),

                    Text("Regular habit",
                      style: TextStyle(
                          fontFamily: bold,

                          fontSize: 14,
                          color: Theme.of(context).brightness==Brightness.light?HexColor("#E9E9F7"):HexColor("#2C2C2C")

                      ),


                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ListenableProvider.value(
                  value: habitProvider,
                  child: HabitTaskScreen(habit: false, edit: false,)))

              );

            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(
                  "images/activity/one_time_task.svg",
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.fitWidth,
                ),
                Row(
                  children: [
                    SizedBox(width: 10,),
                    SvgPicture.asset("images/activity/task.svg",

                        color: Theme.of(context).brightness==Brightness.light?HexColor("#E9E9F7"):HexColor("#2C2C2C")

                    ),
                    SizedBox(width: 10,),

                    Text("One time task",
                      style: TextStyle(
                          fontFamily: bold,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).brightness==Brightness.light?HexColor("#E9E9F7"):HexColor("#2C2C2C")
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),



        ],
      ),
    );
  }
}
