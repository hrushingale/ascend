import 'package:ascend/data/fonts.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class SubscriptionScreen extends StatelessWidget {

  static const route='/subscription';


  const SubscriptionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.bottomCenter,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "images/subscription/subscription.png"
            ),
            fit: BoxFit.fill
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
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              Text("Try Ascend for free",
              style: TextStyle(
                letterSpacing: 2,
                fontFamily: semiBold,
                fontSize: 22,
                color: HexColor("#E9E9F7"),
                fontWeight: FontWeight.bold
              ),
              ),
              Column(

                crossAxisAlignment: CrossAxisAlignment.center,

                children: [
                  Row(
                    children: [
                      Icon(Icons.done,color: HexColor("#FD8128"),),
                      SizedBox(width: 10,),
                      Text("Unlock the full Ascend experience",
                      style: TextStyle(
                        fontFamily: semiBold,
                        fontSize: 16,
                        color: HexColor("#E9E9F7").withOpacity(0.8),
                        fontWeight: FontWeight.w500
                      ),

                      )
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.done,color: HexColor("#FD8128"),),
                      SizedBox(width: 10,),
                      Text("A new meditation every day",
                        style: TextStyle(
                            fontFamily: semiBold,
                            fontSize: 16,
                            color: HexColor("#E9E9F7").withOpacity(0.8),
                            fontWeight: FontWeight.w500
                        ),

                      )
                    ],
                  ),
                  Row(

                    children: [
                      Icon(Icons.done,color: HexColor("#FD8128"),),
                      SizedBox(width: 10,),
                      Text("Sleep sounds and bedtime exercises",
                        style: TextStyle(
                            fontFamily: semiBold,
                            fontSize: 16,
                            color: HexColor("#E9E9F7").withOpacity(0.8),
                            fontWeight: FontWeight.w500
                        ),

                      )
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.done,color: HexColor("#FD8128"),),
                      SizedBox(width: 10,),
                      Text("Move mode for mind and body\nfitness",
                        style: TextStyle(
                            fontFamily: semiBold,
                            fontSize: 16,
                            color: HexColor("#E9E9F7").withOpacity(0.8),
                            fontWeight: FontWeight.w500
                        ),

                      )
                    ],
                  ),
                ],
              ),

              Container(
                width: MediaQuery.of(context).size.width,
                height: 110,
                decoration: BoxDecoration(
                  color: HexColor("#FECE02"),
                  borderRadius: BorderRadius.circular(10)
                ),
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                    Text("Lorem ipsum dolor sit amet, consectetur ffh adipiscing elit",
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
              Container(
                width: MediaQuery.of(context).size.width,
                height: 48,
                child: ElevatedButton(
                  onPressed: (){

                  },
                  child: Text("Try free and subscribe",
                    style: TextStyle(
                      letterSpacing: 1,
                      fontFamily: semiBold,
                      color: HexColor("#E9E9F7"),
                      fontWeight: FontWeight.w600,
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
        ),
      ),
    );
  }
}
