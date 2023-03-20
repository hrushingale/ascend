import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:ascend/model/music_data.dart';
import 'package:ascend/screens/player_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MusicTile extends StatefulWidget {
  HabitData? habitData;
  bool dailyMusic;
  MusicData musicData;
  bool explorePage;
  int index;
  MusicTile({Key? key,required this.musicData,required this.explorePage,required this.index,required this.dailyMusic,required this.habitData}) : super(key: key);

  @override
  State<MusicTile> createState() => _MusicTileState();
}

class _MusicTileState extends State<MusicTile> {

  bool subscriber=false;
  Future fetchPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final sub = prefs.getBool('subscriber')??false;
    print("subscriber:"+sub.toString());
    setState(() {
      subscriber=sub;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchPrefs();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            GestureDetector(
              onTap: (){
                if(subscriber){
                  if(widget.dailyMusic){
                    widget.habitData!.musicData=widget.musicData;
                    widget.habitData!.save();
                    print("habit music saved");


                  }
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(musicData: widget.musicData, habitData: widget.habitData)));

                }
                else if(!subscriber&&widget.index>1){
                  Fluttertoast.showToast(
                      msg: "Please subscribe for premium content!",
                      toastLength: Toast.LENGTH_LONG,
                      gravity: ToastGravity.BOTTOM,
                      timeInSecForIosWeb: 1,
                      backgroundColor: Colors.grey,
                      textColor: Colors.white,
                      fontSize: 16.0
                  );
                }
                else{
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(musicData: widget.musicData, habitData: widget.habitData)));

                }

                // else{
                //   Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(musicData: musicData, habitData: habitData)));
                //
                // }
              },
              child: Container(
              width: (widget.explorePage)?150:widget.dailyMusic?150:100,
              height: (widget.explorePage)?150:widget.dailyMusic?150:100,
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
            ),
            (widget.dailyMusic&&widget.index>1)?Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle
                ),
                child: Center(
                  child:
                  SvgPicture.asset("images/explore/crown.svg")
                ),
              ),
            ):Container(width: 35,
              height: 35,),
            (widget.explorePage)?GestureDetector(
              onTap: (){
                widget.musicData.fav=!widget.musicData.fav;
                widget.musicData.save();
                print("added to liked");
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle
                  ),
                  child: Center(
                    child: (widget.index>1&&!subscriber)?
                        SvgPicture.asset("images/explore/crown.svg")

                        :Icon(
                      widget.musicData.fav?Icons.favorite_rounded:Icons.favorite_outline_rounded,
                      color: Colors.redAccent,
                    ),
                  ),
                ),
              ),
            ):Container(width: 35,
              height: 35,),


          ],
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
