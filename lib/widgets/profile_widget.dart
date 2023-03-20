import 'package:ascend/data/fonts.dart';
import 'package:ascend/screens/subscription_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileWidget extends StatefulWidget {
  const ProfileWidget({Key? key}) : super(key: key);

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> {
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
    User? user=FirebaseAuth.instance.currentUser;

    return Container(
      alignment: Alignment.topCenter,



      child: (user!=null)?Container(

        margin: EdgeInsets.only(top: 50),
        width: MediaQuery.of(context).size.width*0.9,
        height: 150,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(20)
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                (user!=null)?CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                      user!.photoURL.toString()
                  ),
                ):const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person),
                ),
                SizedBox(height: 10,),
                Text(user.displayName.toString(),

                  style: TextStyle(
                      fontFamily: bold,
                      fontSize: 15,
                      color: Theme.of(context).colorScheme.onSecondaryContainer
                  ),
                  textAlign: TextAlign.center,

                ),
              ],
            ),

            subscriber?Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset("images/explore/crown.svg"),
                SizedBox(width: 10,),
                Text("Premium User",

                  style: TextStyle(
                      fontFamily: bold,
                      fontSize: 20,
                      color: Theme.of(context).colorScheme.onSecondaryContainer
                  ),
                  textAlign: TextAlign.center,

                ),
              ],
            ):ElevatedButton.icon(

              icon:SvgPicture.asset("images/explore/crown.svg"),
                style: ElevatedButton.styleFrom(
                  primary: HexColor("#DF8D2E"),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),


                onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>SubscriptionScreen(registration: false)));

            },

                label: Text(
              "Upgrade",
                  style: TextStyle(
                    color: HexColor("#E9E9F7"),
                    fontSize: 16,
                    fontFamily: bold
                  ),


            )),




          ],

        )):Container(
        margin: EdgeInsets.only(top: 60),
        width: MediaQuery.of(context).size.width*0.9,
        height: 80,
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(20)
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Guest User",
              style: TextStyle(
                  fontFamily: bold,
                  fontSize: 15,
                  color: Theme.of(context).colorScheme.onSecondaryContainer
              ),

              textAlign: TextAlign.center,

            ),
          ],
        ),
      ),
    );
  }
}
