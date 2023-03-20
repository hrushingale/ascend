
import 'package:ascend/screens/subscription_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/fonts.dart';
import '../provider/google_sign_in.dart';
import 'login_screen.dart';

class AccountScreen extends StatefulWidget {
  static const route='/account';

  const AccountScreen({Key? key}) : super(key: key);

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool subscriber=false;

  void logOutGuest() async{

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('guest', false);
    print("account set at guest");

  }

  Future<void> subscribeUser(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('subscriber', true);
    print("user subscribed");
  }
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
    // final userProvider=Provider.of<UserRegistrationProvider>(context);
    User? user=FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: HexColor("#040726"),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            (user!=null)?
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10,top: 20),
                  child: Row(

                    children: [
                      IconButton(
                          onPressed: (){
                            Navigator.pop(context);
                          },
                          constraints: BoxConstraints(),
                          icon: Icon(Icons.arrow_back_outlined,color: HexColor("#E6E6EC"),)

                      ),
                      SizedBox(width: 10,),
                      Text("Account",
                        style: TextStyle(
                            fontFamily: bold,
                            fontSize: 20,
                            color: HexColor("#E6E6EC")
                        ),

                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20),

                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 65,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: HexColor("#292951"))
                    ),
                    padding: EdgeInsets.only(left: 20,right: 20),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Name",
                          style: TextStyle(
                              fontFamily: semiBold,
                              fontSize: 15,
                              color: HexColor("#E6E6EC")
                          ),

                        ),
                        Text(user.displayName.toString(),
                          style: TextStyle(
                              fontFamily: bold,
                              fontSize: 20,
                              color: HexColor("#EF843D")
                          ),
                          textAlign: TextAlign.right,

                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 10),

                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 65,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: HexColor("#292951"))
                    ),
                    padding: EdgeInsets.only(left: 20,right: 20),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Email",
                          style: TextStyle(
                              fontFamily: semiBold,
                              fontSize: 15,
                              color: HexColor("#E6E6EC")
                          ),

                        ),
                        Container(
                          width: MediaQuery.of(context).size.width*0.45,
                          child: Text(user.email.toString(),
                            style: TextStyle(
                                fontFamily: bold,
                                fontSize: 20,
                                color: HexColor("#EF843D")
                            ),
                            textAlign: TextAlign.right,


                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 10),

                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 65,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: HexColor("#292951"))
                    ),
                    padding: EdgeInsets.only(left: 20,right: 20),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Subscription",
                          style: TextStyle(
                              fontFamily: semiBold,
                              fontSize: 15,
                              color: HexColor("#E6E6EC")
                          ),

                        ),
                        Container(

                          child: ElevatedButton.icon(
                              onPressed: (){
                                // userProvider.setSubscriber(true);
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>SubscriptionScreen(registration: false,)));


                              },
                              style: ElevatedButton.styleFrom(
                                primary: HexColor("#F37E31"),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
                              ),
                              icon: SvgPicture.asset("images/explore/crown.svg",width: 20,),
                              label:Text(
                              subscriber?"Premium User":"Upgrade",

                                style: TextStyle(
                                  fontFamily: bold,
                                  fontSize: 14,
                                  color: HexColor("#E9E9F7")
                                ),


                              )
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            )
                :Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10,top: 20),
                      child: Row(

                        children: [
                          IconButton(
                              onPressed: (){
                                Navigator.pop(context);
                              },
                              constraints: BoxConstraints(),
                              icon: Icon(Icons.arrow_back_outlined,color: HexColor("#E6E6EC"),)

                          ),
                          SizedBox(width: 10,),
                          Text("Account",
                            style: TextStyle(
                                fontFamily: bold,
                                fontSize: 20,
                                color: HexColor("#E6E6EC")
                            ),

                          ),
                        ],
                      ),
                    ),

                    Padding(
              padding: const EdgeInsets.only(left: 20,right: 20),

              child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: HexColor("#292951"))
                    ),
                    padding: EdgeInsets.only(left: 20,right: 20),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Name",
                        style: TextStyle(
                          fontFamily: semiBold,
                          fontSize: 20,
                          color: HexColor("#E6E6EC")
                        ),

                        ),
                        Text("Guest",
                          style: TextStyle(
                              fontFamily: bold,
                              fontSize: 20,
                              color: HexColor("#EF843D")
                          ),

                        ),
                      ],
                    ),
              ),
            ),
                  ],
                ),
            Padding(
              padding: EdgeInsets.only(left: 20,right: 20,bottom: 20),
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 48,
                child: ElevatedButton.icon(
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      final guestStatus = prefs.getBool('guest')??false;

                      if(guestStatus){
                        logOutGuest();
                      }
                      else{

                        final provider=Provider.of<GoogleSignInProvider>(context,listen:false);
                        provider.logout();
                        print("logged out");
                        // Navigator.pushNamedAndRemoveUntil(context, LoginScreen.route, (route) => false);


                      }




                      Navigator.of(context)
                          .pushNamedAndRemoveUntil(LoginScreen.route, (Route<dynamic> route) => false);


                    },
                    icon: Icon(Icons.power_settings_new_rounded,color: HexColor("#E6E6EC"),),
                    label: Text("Log out",
                  style: TextStyle(
                      fontFamily: bold,
                      fontSize: 18,
                      color: HexColor("#E6E6EC")
                  ),
                ),
                  style: ElevatedButton.styleFrom(
                    primary: HexColor("#F37E31"),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
                  ),

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
