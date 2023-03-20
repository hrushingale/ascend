

import 'package:ascend/data/fonts.dart';
import 'package:ascend/main.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:ascend/provider/habit_task_provider.dart';
import 'package:ascend/widgets/AudioSelection.dart';
import 'package:ascend/widgets/audio_selection_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
// import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../data/dummy_data.dart';
import '../model/music_data.dart';
import '../widgets/musicTile.dart';
import 'bottom_nav_screen.dart';

class HabitTaskEdit extends StatefulWidget {



  Stream<MusicData> musicData;
  HabitData habitData;


  HabitTaskEdit({Key? key,required this.habitData,required this.musicData}) : super(key: key);

  @override
  State<HabitTaskEdit> createState() => _HabitTaskEditState();
}

class _HabitTaskEditState extends State<HabitTaskEdit> {
  DateFormat dateFormat=DateFormat('dd MMM yyyy');
  TextEditingController name=TextEditingController(text: '');
  late DateTime dateTime;
  late int repeats,category;
  late MusicData music;

  Future<void> changeDate() async {
    final box=await Hive.openBox('timeDetails');
    DateTime initial=box.get('initialDate');
    DateTime? selectedDate=await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate:initial,
        lastDate: DateTime(2032,12,31),
        builder: (context,child){
          return Theme(
            data: (Theme.of(context).brightness==Brightness.dark)?ThemeData().copyWith(
              colorScheme: ColorScheme.light(
                primary: HexColor("#D16835"),
                onPrimary: HexColor("#474747"),
                surface: HexColor("#D16835"),
                onSurface: Colors.white,



              ),
              dialogBackgroundColor: HexColor("#222222"),




            ):
            ThemeData().copyWith(
              colorScheme: ColorScheme.light(
                primary: HexColor("#D16835"),
                onPrimary: HexColor("#191927"),
                surface: HexColor("#D16835"),
                onSurface: HexColor("#191927"),



              ),
              dialogBackgroundColor: HexColor("#E9E9F7"),




            )

            ,
            child: child!,
          );
        }
    );
    if(selectedDate!=null){
      dateTime=selectedDate;
    }
    else{
      dateTime=DateTime.now();
    }

    setState(() {

    });
  }

  void saveHabitTask(){

    widget.habitData.title=name.text;
    widget.habitData.dateCreated=dateTime;
    widget.habitData.category=category;
    widget.habitData.save();
    print("habit edited");

  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dateTime=widget.habitData.dateCreated;
    repeats=widget.habitData.repeats;
    category=widget.habitData.category;
    music=widget.habitData.musicData;
    name.text=widget.habitData.title;

    widget.musicData.listen((event) {
      setMusicData(event);
    });
  }

  void setMusicData(MusicData musicData){
    setState(() {
      music=musicData;
    });
  }

  @override
  Widget build(BuildContext context) {



    return Container(
      height: MediaQuery.of(context).size.height*0.7,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [





              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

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



                        hintText: 'Name',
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
                        changeDate();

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
                            Text("Date",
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

                                Text(dateFormat.format(dateTime),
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
                    SizedBox(height: 50,),



                    Text("I will do it in",
                      style: TextStyle(
                        fontFamily: bold,
                        fontSize: 16,
                        // fontWeight: FontWeight.w600,
                        // color: HexColor("#DADADA")
                      ),

                    ),

                    buttonWidget(context, "Wake-up routine", 0,"category",repeats,category),
                    buttonWidget(context, "During the day", 1,"category",repeats,category),
                    buttonWidget(context, "Sleep routine", 2,"category",repeats,category),

                    SizedBox(height: 50,),
                    // (widget.habit)?Text("Repeats",
                    //   style: TextStyle(
                    //     fontFamily: bold,
                    //     fontSize: 16,
                    //     // fontWeight: FontWeight.w600,
                    //     // color: Theme.of(context).colorScheme.onSecondaryContainer
                    //   ),
                    //
                    // ):Container(),
                    // (widget.habit)?buttonWidget(context, "Daily", 3,"repeats",repeats,category):Container(),
                    // (widget.habit)?buttonWidget(context, "Weekly", 4,"repeats",repeats,category):Container(),
                    // (repeats==4)?SizedBox(height: 10,):Container(),
                    // (repeats==4)?Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     day(context,'M', 0),
                    //
                    //     day(context,'T', 1),
                    //
                    //     day(context,'W', 2),
                    //
                    //     day(context,'T', 3),
                    //
                    //     day(context,'F', 4),
                    //
                    //     day(context,'S', 5),
                    //
                    //     day(context,'S', 6),
                    //
                    //   ],
                    // ):Container(),
                    // (widget.habit)?buttonWidget(context, "Monthly", 5,"repeats",repeats,category):Container(),
                    //
                    // SizedBox(height: 20,),

                    widget.habitData.musicData.title!="Song Title"?Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Sound",
                          style: TextStyle(
                              fontFamily: bold,
                              fontSize: 20,
                              // color: HexColor("#E9E9F7")

                          ),


                        ),





                          GestureDetector(
                          onTap: (){
                            showModalBottomSheet(
                                backgroundColor: Colors.transparent,

                                context: context,
                                builder: (context) {
                                  return Container(

                                    height: 250,

                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),
                                        color: Theme.of(context).colorScheme.primaryContainer

                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [


                                        Padding(
                                          padding: const EdgeInsets.only(left: 20.0),
                                          child: Text("Select audio",
                                            style: TextStyle(
                                                fontFamily: semiBold,
                                                fontSize: 20,
                                                color: Theme.of(context).colorScheme.onPrimaryContainer

                                            ),


                                          ),
                                        ),
                                        SizedBox(height: 20,),
                                        Container(
                                          height: 150,
                                          child: ListView.builder(

                                              itemCount: musicData.length,
                                              scrollDirection: Axis.horizontal,
                                              physics: BouncingScrollPhysics(),
                                              shrinkWrap: true,
                                              itemBuilder: (context,index){

                                                final element=musicData[index];

                                                return GestureDetector(

                                                  onTap: (){
                                                    widget.habitData.musicData=element;
                                                    widget.habitData.save();
                                                    print("music element selected and saved");
                                                    setState(() {

                                                    });
                                                    Navigator.pop(context);

                                                  },
                                                  child: Padding(
                                                    padding: EdgeInsets.only(left: 20),
                                                    child: AudioSelectionTile(musicData: element),
                                                  ),
                                                );



                                              }),
                                        )

                                      ],


                                    ),




                                  );

                                });
                          },
                          child: Text(widget.habitData.musicData.title,
                            style: TextStyle(
                                fontFamily: semiBold,
                                fontSize: 14,
                                color: HexColor("#DF8D2E"),
                                decoration: TextDecoration.underline,
                                decorationThickness: 2

                            ),


                          ),
                        ),

                        // ElevatedButton(
                        //   onPressed: (){
                        //
                        //     showModalBottomSheet(
                        //         backgroundColor: Colors.transparent,
                        //
                        //         context: context,
                        //         builder: (context) {
                        //           return AudioSelection();
                        //
                        //         });
                        //   },
                        //   child: Text("Go to explore",
                        //     style: TextStyle(
                        //         fontFamily: semiBold,
                        //         fontSize: 16,
                        //         color: HexColor("#E9E9F7")
                        //     ),
                        //
                        //   ),
                        //   style: ElevatedButton.styleFrom(
                        //       backgroundColor: HexColor("#DF8D2E"),
                        //       shape: RoundedRectangleBorder(
                        //           borderRadius: BorderRadius.circular(20)
                        //       )
                        //   ),
                        //
                        // ),


                      ],
                    ):Container(
                      width: MediaQuery.of(context).size.width,
                      height: 54,
                      child: OutlinedButton(
                          onPressed: (){



                            showModalBottomSheet(
                                backgroundColor: Colors.transparent,

                                context: context,
                                builder: (context) {
                                  return Container(

                                    height: 250,

                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),
                                        color: Theme.of(context).colorScheme.primaryContainer

                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [


                                        Padding(
                                          padding: const EdgeInsets.only(left: 20.0),
                                          child: Text("Select audio",
                                            style: TextStyle(
                                                fontFamily: semiBold,
                                                fontSize: 20,
                                                color: Theme.of(context).colorScheme.onPrimaryContainer

                                            ),


                                          ),
                                        ),
                                        SizedBox(height: 20,),
                                        Container(
                                          height: 150,
                                          child: ListView.builder(

                                              itemCount: musicData.length,
                                              scrollDirection: Axis.horizontal,
                                              physics: BouncingScrollPhysics(),
                                              shrinkWrap: true,
                                              itemBuilder: (context,index){

                                                final element=musicData[index];

                                                return GestureDetector(

                                                  onTap: (){
                                                    widget.habitData.musicData=element;
                                                    widget.habitData.save();
                                                    print("music element selected and saved");
                                                    setState(() {

                                                    });
                                                    Navigator.pop(context);

                                                  },
                                                  child: Padding(
                                                    padding: EdgeInsets.only(left: 20),
                                                    child: AudioSelectionTile(musicData: element),
                                                  ),
                                                );



                                              }),
                                        )

                                      ],


                                    ),




                                  );

                                });


                          },
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(color: HexColor("#DF8D2E")),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20)
                              )

                          ),
                          child: Text(
                            "Add sound?",
                            style: TextStyle(
                                fontFamily: bold,
                                fontSize: 20,
                                color: Theme.of(context).brightness==Brightness.light?HexColor("#191927"):HexColor("#E9E9F7")
                            ),
                          )
                      ),
                    ),
                    SizedBox(height: 20,),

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
              GestureDetector(
                onTap: (){
                  if(name.text.isNotEmpty){

                    saveHabitTask();

                    Navigator.pop(context);

                  }
                  else{

                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Text field empty!"),
                    ));
                  }

                },
                child: Container(
                  height: 75,
                  decoration: BoxDecoration(
                    color: HexColor("#DF8D2E"),

                  ),
                  child: Center(
                    child: Text(
                      "Save",
                      style: TextStyle(
                          fontFamily: semiBold,
                          // color: HexColor("#2C2C2C"),
                          fontSize: 20
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buttonWidget(BuildContext context,String text,int index,String type,int repeatsIndex,int categoryIndex) {
    // final repeatsIndex=context.watch<HabitTaskProvider>().repeatIndex;
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: GestureDetector(
        onTap: (){
          // context.read<HabitTaskProvider>().setTappedIndex(index,type);
          if(type=="category"){
            category=index;
            print("category:"+category.toString());

          }
          else{
            repeats=index;
            print("repeats:"+repeats.toString());

          }
          setState(() {

          });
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
        // context.read<HabitTaskProvider>().updateWeekly(index);


          switch(index){
            case 0:
              if(!weekly.contains('Monday')){

                weekly.add("Monday");
              }
              else{
                weekly.remove("Monday");
              }
              break;

            case 1:
              if(!weekly.contains('Tuesday')){

                weekly.add("Tuesday");
              }
              else{
                weekly.remove("Tuesday");
              }
              break;


            case 2:
              if(!weekly.contains('Wednesday')){

                weekly.add("Wednesday");
              }
              else{
                weekly.remove("Wednesday");
              }
              break;

            case 3:
              if(!weekly.contains('Thursday')){

                weekly.add("Thursday");
              }
              else{
                weekly.remove("Thursday");
              }
              break;

            case 4:
              if(!weekly.contains('Friday')){

                weekly.add("Friday");
              }
              else{
                weekly.remove("Friday");
              }
              break;

            case 5:
              if(!weekly.contains('Saturday')){

                weekly.add("Saturday");
              }
              else{
                weekly.remove("Saturday");
              }
              break;

            case 6:
              if(!weekly.contains('Sunday')){

                weekly.add("Sunday");
              }
              else{
                weekly.remove("Sunday");
              }
              break;



          }
          print(weekly);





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



