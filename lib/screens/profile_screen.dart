import 'package:ascend/screens/settings_screen.dart';
import 'package:ascend/widgets/sleep_timings_chart.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';


class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key}) : super(key: key);
  User? user=FirebaseAuth.instance.currentUser;
  static const route='/profile';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
       // HexColor("#191927"),
      body: SafeArea(
        child: (user!=null)?Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: HexColor("#DADADA"),width: 2)
              ),
              child: CircleAvatar(

                radius: 40,
                backgroundImage: NetworkImage(
                    user!.photoURL.toString()
                ),
              ),
            ),
            SizedBox(height: 8,),
            Text("Name:"+user!.displayName.toString(),
              style: GoogleFonts.inter(
                  color: Colors.white,fontSize: 16
              ),

            ),
            SizedBox(height: 8,),
            Text("Email:"+user!.email.toString(),
              style: GoogleFonts.inter(
                  color: Colors.white,fontSize: 16
              ),
            ),


          ],

        ):Stack(
          alignment: Alignment.topCenter,
          children:[
            Positioned(
                top: -50,
                left: 0,
                child: SvgPicture.asset('images/profile/cover.svg')),
            Column(
              children: [


                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,

                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: HexColor("#DADADA"))
                        ),
                        child:
                        GestureDetector(

                            onTap: (){
                              Navigator.pushNamed(context, SettingsScreen.route);
                            },
                            child: Icon(Icons.settings,color: HexColor("#DADADA"),)),



                      )



                    ],
                  ),
                ),
                SizedBox(height: 150,),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: SleepTimingsChart(),
                )
              ],
            )
          ],
        ),
      ),


    );
  }
}
