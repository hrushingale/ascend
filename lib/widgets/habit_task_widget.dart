import 'package:ascend/data/fonts.dart';
import 'package:ascend/data/static_data.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:ascend/widgets/sleep_journal.dart';
import 'package:ascend/widgets/slidable_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../provider/habit_task_provider.dart';
import '../provider/homescreen_provider.dart';
import '../screens/habit_task.dart';
import '../screens/habit_task_edit.dart';
import '../screens/music_playlist_screen.dart';
import '../screens/player_screen.dart';
import 'package:ascend/main.dart';


class HabitTaskWidget extends StatelessWidget {
  HabitData habitData;
  HexColor hexColor;
  int index;
  HabitTaskWidget({Key? key,required this.habitData,required this.hexColor,required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final habitProvider = Provider.of<HabitTaskProvider>(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Slidable(
        endActionPane: ActionPane(
          openThreshold: 0.2,


          motion: const ScrollMotion(),
          extentRatio: 0.75,
          children: [
            (habitData.daily!=1)?Builder(builder: (context){
              return GestureDetector(
                  onTap: (){




                    // context.read<HabitTaskProvider>().setName(habitData.title);
                    //
                    // Navigator.push(context,
                    //     MaterialPageRoute(builder: (context)=>ListenableProvider.value(
                    //
                    //         value: habitProvider,
                    //         child: HabitTaskScreen(habit: true, edit: false,)))
                    //
                    // );

                    // Navigator.push(context, MaterialPageRoute(builder: (context)=>))



                      showModalBottomSheet<dynamic>(


                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
                          ),

                          isScrollControlled: true,


                          context: context, builder: (context)=>HabitTaskEdit(

                          habitData: habitData,
                          musicData: musicController.stream
                      )
                      );




                    // Navigator.push(context,
                    //     MaterialPageRoute(
                    //         builder: (context)=>HabitTaskEdit(
                    //             habit: (habitData.repeats==-1)?false:true,
                    //             habitData: habitData, musicData: musicController.stream,
                    //         ))
                    //
                    // );





                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10,right: 10),
                    child: SlidableElement(
                      icon:  Icon(Icons.edit_outlined,),label: 'Edit', hexColor: hexColor,index: index),
                  )

              );


            }):Container(width: 20,),
            Builder(builder: (context){
              return GestureDetector(
                  onTap: (){

                    showDialog(context: context, builder: (context)=>Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                        width: MediaQuery.of(context).size.width*0.8,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: HexColor("#2C2C2C"),
                        ),
                          padding: EdgeInsets.only(top: 20,bottom: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Are you sure you want to delete it?",
                                style: TextStyle(
                                  fontFamily: bold,
                                  fontSize: 16,
                                  color: HexColor("#E9E9F7")
                                ),

                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  TextButton(
                                      onPressed: (){
                                        habitData.delete();

                                        Navigator.pop(context);
                                        print("deleted");

                                      },
                                      child: Text("YES",
                                      style: TextStyle(
                                        fontFamily: semiBold,
                                        fontSize: 16,
                                        color: HexColor("#E9E9F7")
                                      ),


                                      )
                                  ),

                                  TextButton(
                                      onPressed: (){
                                        Navigator.pop(context);

                                      },
                                      child: Text("NO",
                                        style: TextStyle(
                                            fontFamily: semiBold,
                                            fontSize: 16,
                                            color: HexColor("#DF8D2E")
                                        ),


                                      )
                                  )


                                ],

                              ),
                            ],
                          ),

                      )
                      ],
                    ));

                    // habitData.delete();
                    Slidable.of(context)!.close();
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: SlidableElement(icon: Icon(Icons.delete,),label: 'Delete', hexColor: hexColor,index: index),
                  )

              );


            })
          ],
        ),
        child: GestureDetector(
          onTap: (){
            print(habitData.title);
            print(habitData.startDate);

            print(habitData.dateCreated);
            print(habitData.endDate);
            print(habitData.musicData.soundURL);
            context.read<HomeScreenProvider>().addToHistory(null, habitData);

            if(habitData.daily==1){

              if(habitData.title=="Sleep Journal"){
                showModalBottomSheet<dynamic>(

                    context: context,
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10))
                    ),

                    builder: (context)=>SleepJournal(habitData: habitData)
                );
              }
              if(habitData.title=="Morning Meditation"){
                Navigator.push(context, MaterialPageRoute(
                    builder: (context)=>MusicPlaylistScreen(
                      playlistTitle: "Meditate", dailyHabit: true, habitData: habitData,)
                )
                );
              }
              if(habitData.title=="Focus"){
                Navigator.push(context, MaterialPageRoute(
                    builder: (context)=>MusicPlaylistScreen(
                      playlistTitle: "Focus", dailyHabit: true,habitData: habitData,)
                )
                );
              }
              if(habitData.title=="Relax"){
                Navigator.push(context, MaterialPageRoute(
                    builder: (context)=>MusicPlaylistScreen(
                      playlistTitle: "Relax", dailyHabit: true,habitData: habitData,)
                )
                );
              }
              if(habitData.title=="Sleep Music"){
                Navigator.push(context, MaterialPageRoute(
                    builder: (context)=>MusicPlaylistScreen(
                      playlistTitle: "Sleep", dailyHabit: true, habitData: habitData,)
                )
                );
              }
            }
            else if(habitData.musicData.title=="Song Title"){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>MusicPlaylistScreen(
                playlistTitle: "Meditate", dailyHabit: true, habitData: habitData,)
            ));
            }




            else{
              Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(musicData: habitData.musicData, habitData: habitData,)));

            }

            // task_habit.completed=true;
            // habitData.save();
          },
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 80,
            decoration: BoxDecoration(
              color: hexColor,
              borderRadius: BorderRadius.circular(10),

            ),
            padding: EdgeInsets.only(left: 20,right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(habitData.title,style: TextStyle(
                  fontFamily: bold,
                  fontSize: 20,
                ),),
                habitData.completed?
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: HexColor("#34B233"),
                  ),
                  child: Icon(
                    Icons.check,
                    color: HexColor("#ED944D"),
                    size: 30,
                  ),
                ):

                GestureDetector(
                  onTap: (){
                    if(habitData.musicData.title=="Song Title"&&habitData.daily!=1){
                      habitData.completed=true;
                      habitData.save();
                      print("habit data saved");
                    }

                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: HexColor("#F3F3F3"),width: 5)
                    ),


                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
