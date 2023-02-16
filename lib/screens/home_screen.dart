import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../data/fonts.dart';
import '../model/Boxes.dart';
import '../model/habit_data.dart';
import '../provider/homescreen_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../widgets/habit_task_widget.dart';
import '../widgets/slidable_widget.dart';
import 'activity_screen.dart';

class HomeScreen extends StatelessWidget {
  static const route='/home';
  DateFormat day=DateFormat("EEEE");
  DateFormat month=DateFormat("MMMM");
  DateFormat dateFormat=DateFormat("dd MMM yyyyy");
  HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final chosenDate=context.watch<HomeScreenProvider>().chosenDate;
    final page=context.watch<HomeScreenProvider>().page;
    return Scaffold(
       // HexColor("#191927"),

      // bottomSheet:(page==0)?Container(
      //   color: HexColor("#191927"),
      //   height: 60,
      //   width: MediaQuery.of(context).size.width,
      //
      //
      //   child: ElevatedButton(
      //     onPressed: (){
      //
      //       Navigator.pushNamed(context, ActivityScreen.route);
      //
      //     },
      //     style: ElevatedButton.styleFrom(
      //         primary: HexColor("#DF8D2E"),
      //         shape: const RoundedRectangleBorder(
      //             borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10))
      //         )
      //     ),
      //     child: Text(
      //       "Add an activity",
      //       style: TextStyle(
      //           fontFamily: bold,
      //           fontSize: 16
      //       ),
      //     ),
      //
      //   ),
      // ):
      // Container(
      //   color: Colors.transparent,
      //   height: 0,
      //   width: MediaQuery.of(context).size.width,
      //
      // ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20,),
              GestureDetector(
                onTap: (){
                  context.read<HomeScreenProvider>().selectDate(context);
                },
                child: Center(
                  child: Text(
                    chosenDate.day.toString()+" th "+month.format(chosenDate)+" "+day.format(chosenDate),
                    style: TextStyle(
                      fontFamily: bold,
                      // color: HexColor("#FBFBFB"),
                      fontSize: 32,

                    ),
                    textAlign: TextAlign.center,


                  ),
                ),
              ),

              SizedBox(height: 20,),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10,),

                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Text(
                      "Your wake up routine",
                      style: TextStyle(
                          fontFamily: bold,
                          fontSize: 15,
                          // color: HexColor("#FBFBFB")
                      ),
                    ),
                  ),
                  ValueListenableBuilder<Box<HabitData>>(

                      valueListenable: Boxes.getTasksAndHabits().listenable(),

                      builder: (context,box,_){

                        final wakeUpHabits=box.values.where((element) => element.category==0
                            && dateFormat.format(element.dateCreated)==dateFormat.format(chosenDate)


                        ).
                        toList().cast<HabitData>();


                        return
                          ListView.builder(
                              itemCount: wakeUpHabits.length,
                              physics: BouncingScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context,index){
                                final task_habit=wakeUpHabits[index];

                                return Slidable(


                                    endActionPane: ActionPane(
                                      openThreshold: 0.2,


                                      motion: const ScrollMotion(),
                                      extentRatio: 0.68,
                                      children: [
                                        Builder(builder: (context){
                                          return GestureDetector(
                                              onTap: (){





                                              },
                                              child: Padding(
                                                padding: const EdgeInsets.only(left: 10,right: 10),
                                                child: SlidableElement(
                                                  icon:  Icon(Icons.edit_outlined,color: HexColor("#474747")),label: 'Edit',),
                                              )

                                          );


                                        }),
                                        Builder(builder: (context){
                                          return GestureDetector(
                                              onTap: (){
                                                task_habit.delete();
                                                Slidable.of(context)!.close();
                                              },
                                              child: Padding(
                                                padding: const EdgeInsets.only(right: 10),
                                                child: SlidableElement(icon: Icon(Icons.delete,color: HexColor("#474747"),),label: 'Delete',),
                                              )

                                          );


                                        })
                                      ],
                                    ),


                                    child: GestureDetector(

                                        onTap: (){
                                          print(task_habit.title);
                                          print(task_habit.startDate);

                                          print(task_habit.endDate);

                                        },


                                        child: HabitTaskWidget(habitData: task_habit,)));



                              }


                          );



                      }),


                ],
              ),



              SizedBox(height: 20,),
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    // border: Border.all(
                    //     // color: HexColor("#DEDEDE")
                    // )

                    borderRadius: BorderRadius.circular(10)
                ),
                padding: EdgeInsets.only(left: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Day msg",
                      style: TextStyle(
                          fontFamily: bold,
                          fontSize: 15,
                          // color: HexColor("#FBFBFB")
                      ),
                    ),
                    ValueListenableBuilder<Box<HabitData>>(

                        valueListenable: Boxes.getTasksAndHabits().listenable(),

                        builder: (context,box,_){

                          final wakeUpHabits=box.values.where((element) =>

                          element.category==1 && dateFormat.format(element.dateCreated)==dateFormat.format(chosenDate)
                          ).
                          toList().cast<HabitData>();


                          return
                            ListView.builder(
                                itemCount: wakeUpHabits.length,
                                physics: BouncingScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context,index){
                                  final task_habit=wakeUpHabits[index];

                                  return Slidable(


                                      endActionPane: ActionPane(
                                        openThreshold: 0.2,


                                        motion: const ScrollMotion(),
                                        extentRatio: 0.68,
                                        children: [
                                          Builder(builder: (context){
                                            return GestureDetector(
                                                onTap: (){





                                                },
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 10,right: 10),
                                                  child: SlidableElement(
                                                    icon:  Icon(Icons.edit_outlined,color: HexColor("#474747")),label: 'Edit',),
                                                )

                                            );


                                          }),
                                          Builder(builder: (context){
                                            return GestureDetector(
                                                onTap: (){
                                                  task_habit.delete();
                                                  Slidable.of(context)!.close();
                                                },
                                                child: Padding(
                                                  padding: const EdgeInsets.only(right: 10),
                                                  child: SlidableElement(icon: Icon(Icons.delete,color: HexColor("#474747"),),label: 'Delete',),
                                                )

                                            );


                                          })
                                        ],
                                      ),


                                      child: GestureDetector(

                                          onTap: (){
                                            print(task_habit.title);
                                            print(task_habit.startDate);

                                            print(task_habit.endDate);

                                          },


                                          child: HabitTaskWidget(habitData: task_habit,)));



                                }


                            );



                        })

                  ],
                ),
              ),

              SizedBox(height: 20,),
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    // border: Border.all(
                    //     // color: HexColor("#DEDEDE")
                    // ),
                    borderRadius: BorderRadius.circular(10)
                ),
                padding: EdgeInsets.only(left: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Sleep msg",
                      style: TextStyle(
                          fontFamily: bold,
                          fontSize: 15,
                          // color: HexColor("#FBFBFB")
                      ),
                    ),
                    ValueListenableBuilder<Box<HabitData>>(

                        valueListenable: Boxes.getTasksAndHabits().listenable(),

                        builder: (context,box,_){

                          final wakeUpHabits=box.values.where((element) =>

                          element.category==2 && dateFormat.format(element.dateCreated)==dateFormat.format(chosenDate)
                          ).
                          toList().cast<HabitData>();


                          return
                            ListView.builder(
                                itemCount: wakeUpHabits.length,
                                physics: BouncingScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context,index){
                                  final task_habit=wakeUpHabits[index];

                                  return Slidable(


                                      endActionPane: ActionPane(
                                        openThreshold: 0.2,


                                        motion: const ScrollMotion(),
                                        extentRatio: 0.68,
                                        children: [
                                          Builder(builder: (context){
                                            return GestureDetector(
                                                onTap: (){





                                                },
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 10,right: 10),
                                                  child: SlidableElement(
                                                    icon:  Icon(Icons.edit_outlined,color: HexColor("#474747")),label: 'Edit',),
                                                )

                                            );


                                          }),
                                          Builder(builder: (context){
                                            return GestureDetector(
                                                onTap: (){
                                                  task_habit.delete();
                                                  Slidable.of(context)!.close();
                                                },
                                                child: Padding(
                                                  padding: const EdgeInsets.only(right: 10),
                                                  child: SlidableElement(icon: Icon(Icons.delete,color: HexColor("#474747"),),label: 'Delete',),
                                                )

                                            );


                                          })
                                        ],
                                      ),


                                      child: GestureDetector(

                                          onTap: (){
                                            print(task_habit.title);
                                            print(task_habit.startDate);

                                            print(task_habit.endDate);

                                          },


                                          child: HabitTaskWidget(habitData: task_habit,)));



                                }


                            );



                        })

                  ],
                ),
              ),

              SizedBox(height: 200,),


            ],
          ),
        ),
      ),
    );
  }
}
