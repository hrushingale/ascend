import 'package:ascend/data/dummy_data.dart';
import 'package:ascend/main.dart';
import 'package:ascend/provider/habit_task_provider.dart';
import 'package:ascend/screens/habit_task_edit.dart';
import 'package:ascend/screens/onboarding_screen.dart';
import 'package:ascend/screens/player_screen.dart';
import 'package:ascend/widgets/update_time_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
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
import 'habit_task.dart';

class HomeScreen extends StatelessWidget {
  static const route='/home';

  HomeScreen({Key? key}) : super(key: key);

  DateFormat day=DateFormat("EEEE");

  DateFormat month=DateFormat("MMMM");

  DateFormat dateFormat=DateFormat("dd MMM yyyyy");

  @override
  Widget build(BuildContext context) {
    final chosenDate=context.watch<HomeScreenProvider>().chosenDate;
    final page=context.watch<HomeScreenProvider>().page;
    final state=context.watch<HomeScreenProvider>().state;
    final wakeUpTime=context.watch<HomeScreenProvider>().wakeUpTime;
    final sleepTime=context.watch<HomeScreenProvider>().sleepTime;
    // final habitProvider = Provider.of<HabitTaskProvider>(context);

    return Scaffold(
      body: (state)?SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [

            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [
                        HexColor("#CF6E36"),
                        HexColor("#DE802F")
                      ]
                  )
              ),
            ),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: 10,),

                    GestureDetector(
                      onTap: (){
                        context.read<HomeScreenProvider>().selectDate(context);
                      },
                      child: Text(
                        chosenDate.day.toString()+"th "+month.format(chosenDate)+", "+day.format(chosenDate),
                        style: TextStyle(
                          fontFamily: bold,
                          color: Theme.of(context).brightness==Brightness.light?HexColor("#E9E9F7"):HexColor("#191927"),
                          fontSize: 24,

                        ),
                        textAlign: TextAlign.center,


                      ),
                    ),
                    Image.asset("images/homescreen/cover.png")

                  ],
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
                    ),

                    padding: EdgeInsets.only(left: 20,right: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 20,),



                          Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(

                                border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer),


                                borderRadius: BorderRadius.circular(10)
                            ),
                            padding: EdgeInsets.all(10),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [


                                SizedBox(height: 10,),

                                Text(
                                  "Your wake up routine",
                                  style: TextStyle(
                                    fontFamily: bold,
                                    fontSize: 15,
                                    // color: HexColor("#FBFBFB")
                                  ),
                                ),
                                SizedBox(height: 30,),
                                Container(


                                  height: 90
                                  ,
                                  decoration: BoxDecoration(
                                    color: HexColor("#010315"),
                                    borderRadius: BorderRadius.circular(20)
                                  ),
                                  padding: EdgeInsets.all(15),
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      GestureDetector(
                                        onTap: (){
                                          showDialog(
                                              context: context,
                                              builder: (context)=>ChangeNotifierProvider(

                                                create: (context)=>HomeScreenProvider(),
                                                child: UpdateTimeWidget(
                                                    wakeUp: false,
                                                    timeOfDay: sleepTime),
                                              )
                                          );
                                        },
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,

                                          children: [
                                            Text("Sleep time",
                                            style: TextStyle(
                                              color: HexColor("#E6E6EC").withOpacity(0.74),
                                              fontSize: 10,
                                              fontFamily: medium
                                            ),
                                            ),
                                            SizedBox(height: 5,),

                                            Text(
                                              MaterialLocalizations.of(context).formatTimeOfDay(sleepTime),
                                              style: TextStyle(
                                                  fontFamily: semiBold,
                                                  fontSize: 16,
                                                  color: HexColor("#F37E31")
                                              ),

                                            ),

                                          ],
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: (){
                                          showDialog(
                                              context: context,
                                              builder: (context)=>ChangeNotifierProvider(

                                                create: (context)=>HomeScreenProvider(),

                                                child: UpdateTimeWidget(
                                                    wakeUp: true,
                                                    timeOfDay: wakeUpTime),
                                              )
                                          );
                                        },
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text("Wake up time",
                                              style: TextStyle(
                                                  color: HexColor("#E6E6EC").withOpacity(0.74),
                                                  fontSize: 10,
                                                  fontFamily: medium
                                              ),
                                            ),
                                            SizedBox(height: 5,),
                                            Text(
                                              MaterialLocalizations.of(context).formatTimeOfDay(wakeUpTime),
                                              style: TextStyle(
                                                fontFamily: semiBold,
                                                fontSize: 16,
                                                color: HexColor("#F37E31")
                                              ),

                                            ),

                                          ],
                                        ),
                                      ),
                                      Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            width:50,
                                            height: 50,

                                            child: CircularProgressIndicator(


                                              backgroundColor: HexColor("#695D5D"),
                                            strokeWidth: 5,
                                            color: HexColor("#F37E31"),
                                            value:(context.read<HomeScreenProvider>().returnHourDifference(today.subtract(Duration(days: 1)), today))/60/24,
                                        ),
                                          ),
                                          Text("${(context.read<HomeScreenProvider>().returnHourDifference(today.subtract(const Duration(days: 1)), today))~/60}".padLeft(2,'0')+
                                              ":"+
                                                  "${(context.read<HomeScreenProvider>().returnHourDifference(today.subtract(const Duration(days: 1)), today))%60}".padLeft(2,'0'),
                                            style: TextStyle(
                                              fontFamily: semiBold,
                                              fontSize: 12,
                                              color: HexColor("#F37E31")
                                            ),

                                          )],
                                      )
                                    ],
                                  ),

                                ),
                                SizedBox(height: 30,),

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
                                              return HabitTaskWidget(
                                                habitData: task_habit, hexColor: HexColor("#C15555"), index: index,
                                              );




                                              // return Slidable(
                                              //
                                              //
                                              //     endActionPane: ActionPane(
                                              //       openThreshold: 0.2,
                                              //
                                              //
                                              //       motion: const ScrollMotion(),
                                              //       extentRatio: 0.68,
                                              //       children: [
                                              //         Builder(builder: (context){
                                              //           return GestureDetector(
                                              //               onTap: (){
                                              //
                                              //
                                              //
                                              //
                                              //                 context.read<HabitTaskProvider>().setName(task_habit.title);
                                              //
                                              //                 Navigator.push(context,
                                              //                     MaterialPageRoute(builder: (context)=>ListenableProvider.value(
                                              //
                                              //                     value: habitProvider,
                                              //                     child: HabitTaskScreen(habit: true, edit: false,)))
                                              //
                                              //                 );
                                              //
                                              //                 // Navigator.push(context, MaterialPageRoute(builder: (context)=>))
                                              //
                                              //                 // Navigator.push(context,
                                              //                 //     MaterialPageRoute(
                                              //                 //         builder: (context)=>HabitTaskEdit(
                                              //                 //             habit: (task_habit.repeats==-1)?false:true,
                                              //                 //             habitData: task_habit, musicData: musicController.stream,
                                              //                 //         ))
                                              //                 //
                                              //                 // );
                                              //
                                              //
                                              //
                                              //
                                              //
                                              //               },
                                              //               child: Padding(
                                              //                 padding: const EdgeInsets.only(left: 10,right: 10),
                                              //                 child: SlidableElement(
                                              //                   icon:  Icon(Icons.edit_outlined,color: HexColor("#474747")),label: 'Edit',),
                                              //               )
                                              //
                                              //           );
                                              //
                                              //
                                              //         }),
                                              //         Builder(builder: (context){
                                              //           return GestureDetector(
                                              //               onTap: (){
                                              //                 task_habit.delete();
                                              //                 Slidable.of(context)!.close();
                                              //               },
                                              //               child: Padding(
                                              //                 padding: const EdgeInsets.only(right: 10),
                                              //                 child: SlidableElement(icon: Icon(Icons.delete,color: HexColor("#474747"),),label: 'Delete',),
                                              //               )
                                              //
                                              //           );
                                              //
                                              //
                                              //         })
                                              //       ],
                                              //     ),
                                              //
                                              //
                                              //     child: GestureDetector(
                                              //
                                              //         onTap: (){
                                              //           print(task_habit.title);
                                              //           print(task_habit.startDate);
                                              //
                                              //           print(task_habit.endDate);
                                              //           print(task_habit.musicData.soundURL);
                                              //           context.read<HomeScreenProvider>().addToHistory(null, task_habit);
                                              //
                                              //           Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(musicData: task_habit.musicData, habitData: task_habit,)));
                                              //           // task_habit.completed=true;
                                              //           // task_habit.save();
                                              //         },
                                              //
                                              //         child: HabitTaskWidget(habitData: task_habit, hexColor: HexColor("#ED944D"), index: index,)));

                                            }


                                        );



                                    }),


                              ],
                            ),
                          ),



                          SizedBox(height: 20,),
                          Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(

                                border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer),


                                borderRadius: BorderRadius.circular(10)
                            ),
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  "Daily schedule",
                                  style: TextStyle(
                                    fontFamily: bold,
                                    fontSize: 15,
                                    // color: HexColor("#FBFBFB")
                                  ),
                                ),

                                SizedBox(height: 10,),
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


                                              return HabitTaskWidget(
                                                habitData: task_habit, hexColor: HexColor("#9A49B1"), index: index,
                                              );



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

                                border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer),


                                borderRadius: BorderRadius.circular(10)
                            ),
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  "Sleep routine",
                                  style: TextStyle(
                                    fontFamily: bold,
                                    fontSize: 15,
                                    // color: HexColor("#FBFBFB")
                                  ),
                                ),

                                SizedBox(height: 10,),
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
                                              return HabitTaskWidget(
                                                habitData: task_habit, hexColor: HexColor("#008080"), index: index,
                                              );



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
                ),
              ],
            ),


          ],
        )

        
      ):Center(child: CircularProgressIndicator(),),
    );
  }
}
