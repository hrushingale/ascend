import 'package:ascend/provider/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LoggedInWidget extends StatelessWidget {
  const LoggedInWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final user=FirebaseAuth.instance.currentUser!;

    return Scaffold(
      appBar: AppBar(
        primary: true,
        title:

          GestureDetector(

              onTap: (){
                final provider=Provider.of<GoogleSignInProvider>(context,listen:false);
                provider.logout();
              },
              child: Text("Log Out")),

        ),

      body: Container(
        alignment: Alignment.center,
        color: Colors.blueGrey.shade900,

        child: Column(
          children: [
            Text(
              'Profile',
            style: GoogleFonts.inter(
              fontSize: 24,
              color: Colors.white
            ),
            ),
            SizedBox(height: 32,),
            CircleAvatar(
              radius: 40,
                backgroundImage: NetworkImage(
                  user.photoURL!
                ),
            ),
            SizedBox(height: 8,),
            Text("Name:"+user.displayName!,
            style: GoogleFonts.inter(
              color: Colors.white,fontSize: 16
            ),

            ),
            SizedBox(height: 8,),
            Text("Email:"+user.email!,
              style: GoogleFonts.inter(
                  color: Colors.white,fontSize: 16
              ),
            ),

          ],
        ),
      ),


    );
  }
}
