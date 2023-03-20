import 'package:ascend/data/fonts.dart';
import 'package:ascend/screens/login_screen.dart';
import 'package:ascend/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionScreen extends StatefulWidget {

  static const route='/subscription';
  bool registration;


  SubscriptionScreen({Key? key,required this.registration}) : super(key: key);

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {

  Future<void> subscribeUser(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('subscriber', true);
    print("user subscribed");
  }

  Future fetchPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final sub = prefs.getBool('subscriber')??false;
    print("subscriber:"+sub.toString());
    return sub;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(



      body: SafeArea(
        child: Stack(
          children: [
            Container(
            width: MediaQuery.of(context).size.width,
            alignment: Alignment.bottomCenter,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  "images/subscription/subscription.png"
                ),
                fit: BoxFit.cover
              )
            ),
            child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height*0.65,

            decoration: BoxDecoration(
              color: HexColor("#191927"),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))
            ),
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Column(

                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Text("Try Ascend for free",
                      style: TextStyle(
                          fontFamily: bold,
                          fontSize: 22,
                          color: HexColor("#E9E9F7"),
                      ),
                    ),
                    SizedBox(height: 20,),

                    Row(
                      children: [
                        Icon(Icons.done,color: HexColor("#FD8128"),),
                        SizedBox(width: 10,),
                        Text("Unlock the full Ascend experience",
                        style: TextStyle(
                          fontFamily: semiBold,
                          fontSize: 16,
                          color: HexColor("#E9E9F7").withOpacity(0.8),
                        ),

                        )
                      ],
                    ),
                    SizedBox(height: 20,),
                    Row(
                      children: [
                        Icon(Icons.done,color: HexColor("#FD8128"),),
                        SizedBox(width: 10,),
                        Text("Remove advertisements",
                          style: TextStyle(
                              fontFamily: semiBold,
                              fontSize: 16,
                              color: HexColor("#E9E9F7").withOpacity(0.8),
                          ),

                        )
                      ],
                    ),
                    SizedBox(height: 20,),
                    Row(

                      children: [
                        Icon(Icons.done,color: HexColor("#FD8128"),),
                        SizedBox(width: 10,),
                        Text("Tools to customise your daily routine",
                          style: TextStyle(
                              fontFamily: semiBold,
                              fontSize: 16,
                              color: HexColor("#E9E9F7").withOpacity(0.8),
                          ),

                        )
                      ],
                    ),

                  ],
                ),

                Column(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 100,
                      decoration: BoxDecoration(
                        color: HexColor("#FECE02"),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Annual - first 14 days free",
                          style: TextStyle(
                            fontFamily: bold,
                            color: HexColor("#212124"),
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),

                          ),
                          SizedBox(height: 10,),
                          Text("then auto-renews at INR 499 per year",
                            style: TextStyle(
                              fontFamily: medium,
                                color: HexColor("#212124"),
                                fontSize: 16,
                                fontWeight: FontWeight.w500
                            ),

                          )

                        ],
                      ),
                    ),

                    SizedBox(height: 20,),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: (){
                          subscribeUser(true);
                          if(widget.registration){
                            Navigator.pushNamedAndRemoveUntil(
                                context,
                                LoginScreen.route,
                                ModalRoute.withName( OnboardingScreen.route)
                            );

                          }
                          else{
                            Navigator.pop(context);
                          }
                        },
                        child: Text("Try free and subscribe",
                          style: TextStyle(
                            fontFamily: semiBold,
                            color: HexColor("#E9E9F7"),
                            fontSize: 18,
                          ),



                        ),
                        style: ElevatedButton.styleFrom(
                            primary: HexColor("#FD8128"),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)
                            )
                        ),


                      ),
                    )
                  ],
                ),


              ],
            ),
              ),
          ),
            IconButton(
                onPressed: (){
                  Navigator.pop(context);
                },
                icon: Icon(Icons.close)
            )
          ],
        ),
      ),
    );
  }
}
