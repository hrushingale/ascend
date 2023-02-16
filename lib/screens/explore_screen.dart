import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/Boxes.dart';
import 'package:ascend/model/music_data.dart';
import 'package:ascend/provider/theme_provider.dart';
import 'package:ascend/screens/music_playlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

class ExploreScreen extends StatelessWidget {
  static const route='/explore';
  TextEditingController searchController=TextEditingController(text: "");
  FocusNode searchNode=FocusNode();

  ExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider=context.watch<ThemeProvider>().isLightMode;
    return Scaffold(
      // backgroundColor: HexColor("#191927"),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                TextField(

                  focusNode: searchNode,
                  autofocus: false,
                  controller: searchController,
                  style: TextStyle(
                    fontFamily: medium,
                      color: Theme.of(context).colorScheme.onSecondaryContainer,

            ),


                  decoration: InputDecoration(

                      // fillColor: HexColor("#222222"),
                      filled: true,

                      contentPadding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*0.02,horizontal: 5),
                      prefixIcon: Container(
                          margin: const EdgeInsets.only(left: 10,right: 10),
                          child: Icon(Icons.search,
                            color: Theme.of(context).colorScheme.onSecondaryContainer,

                          )),


                      prefixIconConstraints: const BoxConstraints(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent),
                        borderRadius: BorderRadius.circular(20),
                      ),


                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(width: 0,style: BorderStyle.none),
                      ),
                      hintText: "Search...",
                      hintStyle: TextStyle(
                      fontFamily: medium,
                      // color:HexColor("#DADADA")
                  ),




                  ),

                  onChanged: (value){


                  },
                ),
                SizedBox(height: 20,),
                Container(
                  width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: HexColor("#DF8D2E")),

                    ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                            Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Text("Liked by you",
                              style: TextStyle(
                                fontFamily: bold,
                                // color: HexColor("#E9E9F7"),
                                fontSize: 24
                              ),


                              ),
                            ),
                      Container(
                        height: 140,

                        child: ValueListenableBuilder<Box<MusicData>>(
                            valueListenable: Boxes.getFavorites().listenable(),
                            builder: (context,box,_){

                              final favorites=box.values.toList().cast<MusicData>();
                              return ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  physics: BouncingScrollPhysics(),
                                  itemCount: favorites.length,
                                  itemBuilder: (context,index){
                                    final fav=favorites[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(left: 10, right: 10),
                                      child: Column(
                                        children: [

                                          CircleAvatar(



                                             // HexColor("#8F7DFF"),
                                            radius: 40,

                                          ),
                                          SizedBox(height: 10,),
                                          Text(fav.title),

                                        ],

                                      ),
                                    );

                                  }

                              );

                            }
                        ),
                      ),
                    ],
                  ),
                ),
                // Container(
                //
                //   width: MediaQuery.of(context).size.width,
                //   height: 200,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(10),
                //     border: Border.all(color: HexColor("#DF8D2E")),
                //
                //   ),
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Padding(
                //         padding: const EdgeInsets.all(10.0),
                //         child: Text("Liked by you",
                //         style: TextStyle(
                //           fontFamily: bold,
                //           color: HexColor("#E9E9F7"),
                //           fontSize: 24
                //         ),
                //
                //
                //         ),
                //       ),
                //
                //     ],
                //   ),
                // ),,
                SizedBox(height: 20,),
                GestureDetector(

                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context)=>MusicPlaylistScreen(
                              playlistTitle: "Meditate")
                      )
                      );
                    },
                    child: exploreWidget("images/explore/meditate.svg", "Meditate")),
                SizedBox(height: 20,),
                GestureDetector(

                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context)=>MusicPlaylistScreen(
                              playlistTitle: "Focus")
                      )
                      );
                    },
                    child: exploreWidget("images/explore/focus.svg", "Focus")),
                SizedBox(height: 20,),
                GestureDetector(

                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context)=>MusicPlaylistScreen(
                              playlistTitle: "Relax")
                      )
                      );
                    },
                    child: exploreWidget("images/explore/relax.svg", "Relax")),
                SizedBox(height: 20,),
                GestureDetector(

                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context)=>MusicPlaylistScreen(
                              playlistTitle: "Sleep")
                      )
                      );
                    },
                    child: exploreWidget("images/explore/sleep.svg", "Sleep")),
                SizedBox(height: 100,)
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget exploreWidget(String image,String text)=>Stack(
    alignment: Alignment.centerLeft,
    children: [
      SvgPicture.asset(image),
      Padding(
        padding: const EdgeInsets.only(left: 20,),
        child: Text(text,
        style: TextStyle(
          fontFamily: bold,
          // color: HexColor("#E9E9F7"),
          fontSize: 24,
        ),

        ),
      )
    ],
  );

}
