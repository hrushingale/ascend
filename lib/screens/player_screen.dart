
import 'dart:ui';

import 'package:ascend/data/dummy_data.dart';
import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/Boxes.dart';
import 'package:ascend/model/music_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

import '../model/habit_data.dart';
import 'completed_screen.dart';

class PlayerScreen extends StatefulWidget {


  HabitData? habitData;
  MusicData musicData;
  PlayerScreen({Key? key,required this.musicData,required this.habitData}) : super(key: key);
  static const route='/player';

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  final audioPlayer=AudioPlayer();
  bool isMute=false;
  Duration _duration= new Duration();
  Duration _position= new Duration();
  // late bool heartTapped;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // checkFavorites();

    setAudio();
  }
  Future setAudio() async{

    audioPlayer.setAudioSource(
        AudioSource.uri(
            Uri.parse(widget.musicData.soundURL),
            tag: MediaItem(

              title: widget.musicData.title,
              id: widget.musicData.soundURL,
              artUri: Uri.parse('https://firebasestorage.googleapis.com/v0/b/ascend-aa443.appspot.com/o/play_store_512.png?alt=media&token=8770cfe4-4251-4182-9852-ffa33a241e21'),


            )
        ));

    audioPlayer.durationStream.listen((event) {
      setState(() {
        _duration=event!;

      });



    });


    audioPlayer.positionStream.listen((event) {

      setState(() {
        _position=event;
      });
      if(widget.habitData!=null){

        if((_position.inSeconds/_duration.inSeconds)>=0.5){

          setState(() {

            widget.habitData?.completed=true;
          });

          widget.habitData?.save();
        }

      }
      else{
        print("this is from explore page");
      }


      if(audioPlayer.position==audioPlayer.duration){
        print("clip ended");
        audioPlayer.stop();
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context)=>CompletedScreen()));


      }
    });
    audioPlayer.play();
    print('audio set');



  }

  // void addToFavorites(){
  //   final box=Boxes.getFavorites();
  //   final elements=box.values.where((element) => element.title==widget.musicData.title);
  //
  //   if(elements.length>0){
  //
  //     elements.forEach((element) {
  //       element.delete();
  //     });
  //
  //
  //     print("removed from favorites");
  //   }
  //   else{
  //     box.add(widget.musicData);
  //     print("added to favorites");
  //   }
  //
  //   checkFavorites();
  //
  //
  //
  // }
  //
  // void checkFavorites(){
  //   final box=Boxes.getFavorites();
  //   final elements=box.values.where((element) => element.soundURL==widget.musicData.soundURL);
  //   if(elements.length>0){
  //     heartTapped=true;
  //   }
  //   else{
  //     heartTapped=false;
  //   }
  //   setState(() {
  //
  //   });
  //
  //
  // }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    audioPlayer.dispose();
  }




  @override
  Widget build(BuildContext context) {
    return (_duration!=Duration.zero)?Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.asset("images/playerscreen/player_bg.svg",fit: BoxFit.cover,),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(

                        icon: Icon(Icons.close,color: HexColor("#FBFBFB"),),
                      constraints: BoxConstraints(),
                      onPressed: (){

                          Navigator.pop(context);
                      },
                      ),
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: HexColor("#2C2C2C")

                        ),
                        child: IconButton(
                          icon: (widget.musicData.fav)?

                          Icon(Icons.favorite,color: HexColor("#F01E1E"),)
                              :Icon(Icons.favorite_border_rounded,color: HexColor("#FBFBFB"),),
                          onPressed: (){

                            widget.musicData.fav=!widget.musicData.fav;
                            widget.musicData.save();

                            // addToFavorites();
                            // setState(() {
                            //
                            // });

                          },
                        ),
                      ),



                    ],
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height*0.05,),
                Text(
                  widget.musicData.title,
                  style: TextStyle(
                    fontFamily: bold,
                    fontSize: 36,
                    color: HexColor("#E9E9F7")
                  ),

                ),
                Text(
                  _position.toString().split(":")[1]+":"+_position.toString().split(":")[2].split(".")[0]

                  +"/"+ _duration.toString().split(":")[1]+":"+_duration.toString().split(":")[2].split(".")[0]


                  ,style: TextStyle(fontFamily:bold,fontSize:24, color: HexColor("#E9E9F7"),fontFeatures: [FontFeature.tabularFigures()])),


                SizedBox(height: MediaQuery.of(context).size.height*0.15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(

                        onTap: () async {
                          await audioPlayer.seek(Duration(seconds: audioPlayer.position.inSeconds - 10));
                        }                        ,
                        child: SvgPicture.asset("images/playerscreen/backward.svg")),
                    SizedBox(width: 10,),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 85,
                            height: 85,
                            child: CircularProgressIndicator(
                              value: (_position.inSeconds/_duration.inSeconds),
                              color: HexColor("#EEAA5B"),

                              strokeWidth: 8,
                            )
                        ),
                        GestureDetector(
                          onTap: (){
                            audioPlayer.playing?audioPlayer.pause():audioPlayer.play();

                          },
                          child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: HexColor("#DF8D2E"),
                              ),
                              child: Center(child: Icon(audioPlayer.playing?Icons.pause_rounded:Icons.play_arrow_rounded,color: Colors.white,size: 50,))

                          ),
                        ),


                      ],
                    ),
                    SizedBox(width: 10,),
                    GestureDetector(
                      onTap: () async {
                        await audioPlayer.seek(Duration(seconds: audioPlayer.position.inSeconds + 10));

                      },
                        child: SvgPicture.asset("images/playerscreen/forward.svg")
                    ),

                  ],

                )


              ],
            )

          ],


        ),
      ),


    ):Center(child: CircularProgressIndicator());
  }
}
