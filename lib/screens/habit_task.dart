

import 'package:ascend/data/fonts.dart';
import 'package:ascend/provider/habit_task_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import 'bottom_nav_screen.dart';

class HabitTaskScreen extends StatelessWidget {

  bool habit;
  DateFormat dateFormat=DateFormat('dd MMM yyyy');

  HabitTaskScreen({Key? key,required this.habit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final name=context.watch<HabitTaskProvider>().name;
    final startDate=context.watch<HabitTaskProvider>().startDate;
    final endDate=context.watch<HabitTaskProvider>().endDate;
    final repeatsIndex=context.watch<HabitTaskProvider>().repeatIndex;

    return Scaffold(
      //  HexColor("#191927"),
      bottomSheet: GestureDetector(
        onTap: (){
          if(habit){

            context.read<HabitTaskProvider>().addHabitToHive();
          }
          else{
            context.read<HabitTaskProvider>().addTaskToHive();

          }
          Navigator.pushNamedAndRemoveUntil(context, BottomNav.route, (route) => false);
        },
        child: Container(
          height: 75,
          decoration: BoxDecoration(
            color: HexColor("#DF8D2E"),

          ),
          child: Center(
            child: Text(
              (habit)?"Create new habit":"Create new task",
              style: TextStyle(
                fontFamily: semiBold,
                // color: HexColor("#2C2C2C"),
                fontSize: 20
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Stack(
                alignment: Alignment.centerLeft,
                children: [
                    (habit)?SvgPicture.asset("images/activity/habit_cover.svg"):
                SvgPicture.asset("images/activity/one_time_cover.svg"),
                Row(
                  children: [
                    SizedBox(width: 10,),
                    SvgPicture.asset(habit?"images/activity/habit.svg":"images/activity/task.svg",
                        color: Theme.of(context).brightness==Brightness.light?HexColor("#E9E9F7"):HexColor("#2C2C2C")


                    ),
                    SizedBox(width: 10,),

                    Text(habit?"Regular habit":"One time task",
                      style: TextStyle(
                          fontFamily: bold,

                          fontSize: 20,
                          color: Theme.of(context).brightness==Brightness.light?HexColor("#E9E9F7"):HexColor("#2C2C2C")

                      ),


                    ),
                  ],
                ),
                ],
              ),



              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row(
                    //   children: [
                    //
                    //     SizedBox(width: 10,),
                    //     Icon(Icons.close, color: HexColor("#FBFBFB")),
                    //     SizedBox(width: 10,),
                    //
                    //     Text(
                    //       (habit)?
                    //       "Regular habit":"One time task",
                    //       style: GoogleFonts.inter(
                    //           fontWeight: FontWeight.w800,
                    //           fontSize: 16,
                    //           color: HexColor("#FBFBFB")
                    //
                    //       ),
                    //     ),
                    //
                    //
                    //
                    //   ],
                    // ),
                    SizedBox(height: 15,),
                    TextField(
                      controller: name,
                      cursorColor: Theme.of(context).colorScheme.onSecondaryContainer,
                      style: TextStyle(

                        fontFamily: semiBold,
                        color: Theme.of(context).colorScheme.onSecondaryContainer,
                      ),




                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),



                          hintText: (habit)?'Habit Name':'Task name',
                          labelStyle: TextStyle(
                            fontFamily: semiBold,
                            color: Theme.of(context).colorScheme.onSecondaryContainer,
                          ),
                          fillColor: Theme.of(context).colorScheme.secondaryContainer,
                          hintStyle: TextStyle(
                            fontFamily: bold,
                              color: Theme.of(context).colorScheme.onSecondaryContainer.withOpacity(0.5),
                              fontSize: 14
                          ),
                          filled: true,

                          // focusColor: HexColor("#DADADA"),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Theme.of(context).colorScheme.secondaryContainer,


                          ),
                            borderRadius: BorderRadius.circular(20)
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Theme.of(context).colorScheme.secondaryContainer,
                              ),
                              borderRadius: BorderRadius.circular(20)

                          ),

                          prefixIconConstraints: const BoxConstraints(
                              minHeight: 10,
                              minWidth: 10
                          ),


                          suffixIcon: name.text.isEmpty?Container(width: 0,):IconButton(icon:Icon(Icons.close,color: HexColor("#DADADA"),),onPressed: (){name.clear();},
                          ),
                          border: OutlineInputBorder(

                          ),

                      ),
                    ),
                    SizedBox(height: 15,),

                    GestureDetector(
                      onTap: (){
                        context.read<HabitTaskProvider>().changeStartDate(context);

                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 54,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.only(left: 10,right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [
                            Text("Start date",
                              style: TextStyle(
                                fontFamily: semiBold,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onSecondaryContainer
                              ),

                            ),
                            Row(

                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                SvgPicture.asset("images/activity/calendar.svg",width: 20,),
                                SizedBox(width: 5,),

                                Text(dateFormat.format(startDate),
                                  style: TextStyle(
                                      fontFamily: semiBold,

                                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15
                                  ),


                                )



                              ],
                            ),

                          ],
                        ),

                      ),
                    ),
                    SizedBox(height: 15,),

                    (habit)?GestureDetector(
                      onTap: (){
                        context.read<HabitTaskProvider>().changeEndDate(context);
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 54,
                        padding: EdgeInsets.only(left: 10,right: 10),

                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("End date",
                              style: TextStyle(
                                  fontFamily: semiBold,

                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onSecondaryContainer
                              ),

                            ),
                            Row(
                              children: [
                                SvgPicture.asset("images/activity/calendar.svg",width: 20,),
                                SizedBox(width: 5,),

                                Text(dateFormat.format(endDate),
                                  style: TextStyle(
                                    fontFamily: semiBold,
                                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15
                                  ),


                                )



                              ],
                            ),

                          ],
                        ),

                      ),
                    ):Container(),
                    SizedBox(height: 15,),

                    Text("I will do it in",
                    style: TextStyle(
                      fontFamily: bold,
                      fontSize: 16,
                      // fontWeight: FontWeight.w600,
                      // color: HexColor("#DADADA")
                    ),

                    ),

                    buttonWidget(context, "When I wake up", 0,"category"),
                    buttonWidget(context, "Afternoon", 1,"category"),
                    buttonWidget(context, "Night", 2,"category"),

                    SizedBox(height: 15,),
                    (habit)?Text("Repeats",
                      style: TextStyle(
                        fontFamily: bold,
                          fontSize: 16,
                          // fontWeight: FontWeight.w600,
                          // color: Theme.of(context).colorScheme.onSecondaryContainer
                      ),

                    ):Container(),
                    (habit)?buttonWidget(context, "Daily", 3,"repeats"):Container(),
                    (habit)?buttonWidget(context, "Weekly", 4,"repeats"):Container(),
                    (repeatsIndex==4)?SizedBox(height: 10,):Container(),
                    (repeatsIndex==4)?Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        day(context,'M', 0),

                        day(context,'T', 1),

                        day(context,'W', 2),

                        day(context,'T', 3),

                        day(context,'F', 4),

                        day(context,'S', 5),

                        day(context,'S', 6),

                      ],
                    ):Container(),
                    (habit)?buttonWidget(context, "Monthly", 5,"repeats"):Container(),

                    SizedBox(height: 80,),
                    // Container(
                    //   width: MediaQuery.of(context).size.width,
                    //   height: 54,
                    //   child: ElevatedButton(
                    //       onPressed: (){
                    //         if(habit){
                    //
                    //           context.read<HabitTaskProvider>().addHabitToHive();
                    //         }
                    //         else{
                    //           context.read<HabitTaskProvider>().addTaskToHive();
                    //
                    //         }
                    //         Navigator.pushNamedAndRemoveUntil(context, BottomNav.route, (route) => false);
                    //       },
                    //       child: Text(
                    //         (habit)?"Create new habit":"Create new task",
                    //         style: GoogleFonts.inter(
                    //           fontWeight: FontWeight.w600,
                    //           fontSize: 18,
                    //           color: HexColor("#E9E9F7")
                    //         ),
                    //
                    //
                    //       ),
                    //     style: ElevatedButton.styleFrom(
                    //       primary: HexColor("#DF8D2E"),
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(20),
                    //       )
                    //     ),
                    //   ),
                    // ),
                    //
                    // SizedBox(height: 80,),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buttonWidget(BuildContext context,String text,int index,String type) {
    final repeatsIndex=context.watch<HabitTaskProvider>().repeatIndex;
    final categoryIndex=context.watch<HabitTaskProvider>().categoryIndex;
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: GestureDetector(
      onTap: (){
        context.read<HabitTaskProvider>().setTappedIndex(index,type);
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 54,
        decoration: BoxDecoration(
            color: (repeatsIndex==index||categoryIndex==index)?
            HexColor("#DF8D2E"):
            Theme.of(context).colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(20)
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontFamily: semiBold,
                // fontWeight: FontWeight.w600,
                fontSize: 14,
                // color: HexColor("#DADADA")
            ),

          ),
        ),
      ),
  ),
    );
  }

  Widget day(BuildContext context,String letter,int index) {

    List<String> weekDays=['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'];
    final weekly=context.watch<HabitTaskProvider>().weekly;
    return GestureDetector(


    onTap: (){
      context.read<HabitTaskProvider>().updateWeekly(index);


    },
    child: Container(
      width: 30, height: 30,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: (weekly.contains(weekDays[index]))?HexColor("#DF8D2E"):
          Theme.of(context).colorScheme.secondaryContainer
      ),

      child: Center(
        child: Text(
          letter,
          style: TextStyle(
              fontFamily: medium,
              fontSize: 16,

              // color: HexColor("#EFEFEF")
          ),
        ),
      ),
    ),
  );
  }
}



