import 'package:ascend/model/music_data.dart';
import 'package:ascend/provider/homescreen_provider.dart';
import 'package:ascend/screens/player_screen.dart';
import 'package:ascend/widgets/musicTile.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import '../data/dummy_data.dart';
import '../data/fonts.dart';
import '../model/Boxes.dart';
import '../model/habit_data.dart';

class MusicPlaylistScreen extends StatelessWidget {
  String playlistTitle;
  bool dailyHabit;
  HabitData? habitData;
  MusicPlaylistScreen({Key? key,required this.playlistTitle,required this.dailyHabit,required this.habitData}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(
      create: (_)=>HomeScreenProvider(),
      child: Scaffold(
         // HexColor("#191927"),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    children: [
                      GestureDetector(
                          onTap: (){
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back,
                            // color: HexColor("#FBFBFB"),
                          )),
                      SizedBox(width: 10,),

                      Text(playlistTitle,
                        style: TextStyle(
                            fontFamily: bold,
                            fontSize: 24,
                            // color: HexColor("#FBFBFB")

                        ),
                      )


                    ],
                  ),
                ),

          ValueListenableBuilder<Box<MusicData>>(
            valueListenable: Boxes.getMusicData().listenable(),
            builder: (context,box,_){

              final music=box.values.where((element) => element.type==playlistTitle


              ).
              toList().cast<MusicData>();
              return GridView.builder(
                itemCount: music.length,
                physics: BouncingScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context,index){

                  final element=music[index];

                  return GestureDetector(

                      onTap: (){
                        // music.fav=!music.fav;
                        // music.save();
                        context.read<HomeScreenProvider>().addToHistory(element, null);
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(musicData: element, habitData: null,)));
                      },
                      child: MusicTile(musicData: element, explorePage: !dailyHabit, index: index, dailyMusic: dailyHabit, habitData: habitData,));



                },
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1,
                    mainAxisSpacing: MediaQuery.of(context).size.height*0.04
                ),

              );
            }

          ),











                // ValueListenableBuilder<Box<MusicData>>(
                //
                //     valueListenable: Boxes.getMusicData().listenable(),
                //
                //     builder: (context,box,_){
                //
                //       final musicData=box.values.where(
                //               (element) => element.type==playlistTitle
                //
                //
                //       ).
                //       toList().cast<MusicData>();
                //
                //
                //       return
                //         ListView.builder(
                //             itemCount: musicData.length,
                //             physics: BouncingScrollPhysics(),
                //             shrinkWrap: true,
                //             itemBuilder: (context,index){
                //               final music=musicData[index];
                //
                //               return MusicTile(musicData: music);
                //
                //
                //
                //             }
                //
                //
                //         );
                //
                //
                //
                //     }),



              ],
            ),
          ),
        ),


      ),
    );
  }
}
