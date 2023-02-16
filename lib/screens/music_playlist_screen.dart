import 'package:ascend/model/music_data.dart';
import 'package:ascend/screens/player_screen.dart';
import 'package:ascend/widgets/musicTile.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../data/dummy_data.dart';
import '../data/fonts.dart';
import '../model/Boxes.dart';

class MusicPlaylistScreen extends StatelessWidget {
  String playlistTitle;
  MusicPlaylistScreen({Key? key,required this.playlistTitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                          fontFamily: extraBold,
                          fontWeight: FontWeight.w800,
                          fontSize: 24,
                          // color: HexColor("#FBFBFB")

                      ),
                    )


                  ],
                ),
              ),







              GridView.builder(
                  itemCount: musicData.where((element) => element.type==playlistTitle).length,
                  physics: BouncingScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context,index){
                    final elements=musicData.where((element) => element.type==playlistTitle).toList().cast<MusicData>();
                    final music=elements[index];

                    return GestureDetector(

                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(musicData: music)));
                        },
                        child: MusicTile(musicData: music));



                  },
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1,
                mainAxisSpacing: MediaQuery.of(context).size.height*0.04
              ),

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


    );
  }
}
