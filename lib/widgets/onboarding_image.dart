import 'package:ascend/data/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class OnboardingImage extends StatelessWidget {

  bool Svg;

  String url;
  String text1;
  String text2;

  OnboardingImage({Key? key,required this.Svg,required this.url,required this.text1,required this.text2}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(

      decoration: BoxDecoration(
          color: HexColor("#191927"),
        image: DecorationImage(

            image: AssetImage(url),
            fit: BoxFit.fill,
        )
      ),


      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.bottomLeft,
            width: MediaQuery.of(context).size.width*0.7,
            margin: EdgeInsets.only(bottom: 120,left: 20),
            child: Column(
              children: [
                Text(
                  text1,
                style: TextStyle(
                  fontFamily: bold,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: HexColor("#E9E9F7")
                ),

                ),
                SizedBox(height: 10,),
                Text(
                  text2,
                  style: TextStyle(
                      fontFamily: medium,
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: HexColor("#E9E9F7")
                  ),

                ),
              ],
            ),
          ),

        ],
      )

    );
  }
}
