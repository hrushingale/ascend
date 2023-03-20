import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class SlidableElement extends StatelessWidget {

  Icon icon;
  String label;
  int index;
  HexColor hexColor;

  SlidableElement({Key? key,required this.icon,required this.label,required this.hexColor,required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width:MediaQuery.of(context).size.width*0.25,
      height:MediaQuery.of(context).size.height*0.25,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: hexColor
      ),
      child: Center(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,

            children:[

              icon,
              Text(
                label,
                style: GoogleFonts.inter(

                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    // color: HexColor("#474747")
                ),


              )
            ]

        ),
      ),


    );
  }
}
