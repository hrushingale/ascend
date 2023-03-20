import 'package:ascend/data/dummy_data.dart';
import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/music_data.dart';
import 'package:ascend/provider/habit_task_provider.dart';
import 'package:ascend/widgets/audio_selection_tile.dart';
import 'package:ascend/widgets/musicTile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/habit_data.dart';

class AudioSelection extends StatefulWidget {


  HabitData? habitData;
  AudioSelection({Key? key}) : super(key: key);

  @override
  State<AudioSelection> createState() => _AudioSelectionState();
}

class _AudioSelectionState extends State<AudioSelection> {
  @override
  Widget build(BuildContext context) {
    final music=context.watch<HabitTaskProvider>().music;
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
                      if(widget.habitData!=null){
                        widget.habitData!.musicData=element;
                        widget.habitData!.save();
                        setState(() {

                        });
                        print("music edited and saved");
                      }
                      else{
                        context.read<HabitTaskProvider>().setMusicData(element);
                        print("music element selected");
                        Navigator.pop(context);
                      }



                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: AudioSelectionTile(musicData: element,),
                    ),
                  );



            }),
          )

        ],


      ),




    );
  }
}
