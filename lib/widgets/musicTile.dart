import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/music_data.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class MusicTile extends StatelessWidget {
  MusicData musicData;
  MusicTile({Key? key,required this.musicData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.blueGrey
          ),
          alignment: Alignment.topRight,
          padding: EdgeInsets.all(8),
          child: Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: HexColor("#4F4F4F"),
              shape: BoxShape.circle
            ),
            child: Center(
              child: Icon(
                musicData.fav?Icons.favorite_rounded:Icons.favorite_outline_rounded,
                color: Colors.redAccent,
              ),
            ),
          ),

        ),
        SizedBox(height: 10,),
        Text(
          musicData.title,
          style: TextStyle(
            fontFamily: bold,
            fontSize: 16,
            // color: HexColor("#E9E9F7")
          ),

        )
      ],
    );
  }
}
