import 'package:ascend/model/habit_data.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../data/fonts.dart';
import '../model/music_data.dart';

class AudioSelectionTile extends StatefulWidget {
  MusicData musicData;
  AudioSelectionTile({Key? key,required this.musicData}) : super(key: key);

  @override
  State<AudioSelectionTile> createState() => _AudioSelectionTileState();
}

class _AudioSelectionTileState extends State<AudioSelectionTile> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),

          ),
          padding: EdgeInsets.all(8),
          child: CachedNetworkImage(
            imageUrl: widget.musicData.imageURL,
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),

                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            placeholder: (context, url) => CircularProgressIndicator(),
            errorWidget: (context, url, error) => Icon(Icons.error),
          ),

        ),
        SizedBox(height: 10,),
        Text(
          widget.musicData.title,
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
