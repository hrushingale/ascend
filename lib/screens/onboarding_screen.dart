
import 'package:ascend/data/fonts.dart';
import 'package:ascend/provider/google_sign_in.dart';
import 'package:ascend/provider/theme_provider.dart';
import 'package:ascend/screens/login_screen.dart';
import 'package:ascend/screens/wakeup_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../provider/onboarding_provider.dart';
import '../widgets/onboarding_image.dart';
import 'package:provider/provider.dart';



class OnboardingScreen extends StatelessWidget {
  static const route='/onboarding';

  OnboardingScreen({Key? key}) : super(key: key);


  PageController pageController=PageController(initialPage: 0);

  Future fetchPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final onboardingStatus = prefs.getBool('onboardingStatus')??false;
    return onboardingStatus;
  }

  @override
  Widget build(BuildContext context) {
    var page=context.watch<OnboardingProvider>().getPage;
    final isLightMode=context.watch<ThemeProvider>().isLightMode;
    return FutureBuilder(
      future: fetchPrefs(),
      builder: (BuildContext context,AsyncSnapshot<dynamic> snapshot){
        if(snapshot.hasData){
          return (snapshot.data==false)?Scaffold(
             // HexColor("#191927"),
            body: SafeArea(
              child: Stack(
                alignment: Alignment.bottomCenter,
                children:[
                  PageView(
                    onPageChanged: (index){

                      context.read<OnboardingProvider>().setPage(index);


                    },
                    controller: pageController,
                    children: [
                      OnboardingImage(
                        url: 'images/onboarding/1.png',
                        text1: 'Build your morning routine',
                        text2: 'with a calming meditation and a sleep journal',
                        Svg: false,
                      ),
                      OnboardingImage(
                        url: 'images/onboarding/2.png',
                        text1: 'Get your daily work done',
                        text2: 'with our focus and relax playlists to keep stress and distractions away',Svg: false,
                      ),
                      OnboardingImage(
                        url: 'images/onboarding/3.png',
                        text1: 'Fall into deep sleep',
                        text2: 'with sounds of nature and relaxing sleep music', Svg: false,
                      ),

                    ],

                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        // SizedBox(height: MediaQuery.of(context).size.height*0.1,),
                        SmoothPageIndicator(
                          controller: pageController,
                          count: 3,


                          effect: ScrollingDotsEffect(
                              spacing: 10,

                              activeDotColor: HexColor("#F4F4F4"),




                              dotHeight: 8,
                              dotWidth: 8
                          ),

                          onDotClicked: (index)=>pageController.animateToPage(index, duration: const Duration(milliseconds: 500), curve:  Curves.easeInOut),
                        ),
                        Container(
                            height: 48,
                            width: MediaQuery.of(context).size.width*0.45,
                            child: (page!=2)?ElevatedButton(
                              onPressed: (){
                                context.read<OnboardingProvider>().sharedPrefs();
                                Navigator.pushNamed(context, LoginScreen.route);

                              },
                              style: ElevatedButton.styleFrom(

                                  // primary: (isLightMode)?HexColor("#E9E9F7"):HexColor("#0B0B0B"),

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),

                                  )
                              ),
                              child: Text("Sign Up",
                                style: TextStyle(
                                  fontFamily: bold,
                                    fontSize: 18,
                                    // color: HexColor("#F8F8F8"),


                                ),),


                            ):ElevatedButton(
                              onPressed: (){
                                context.read<OnboardingProvider>().sharedPrefs();

                                Navigator.pushNamed(context, LoginScreen.route);
                              },
                              child: Text("Get started",style: GoogleFonts.inter(textStyle:  TextStyle(fontSize: 18,color: HexColor("#F8F8F8"),fontWeight: FontWeight.w600)),),
                              style: ElevatedButton.styleFrom(
                                  // primary: HexColor("#0B0B0B"),

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),

                                  )
                              ),
                            )
                        ),



                      ],
                    ),
                  )
                ] ,
              ),
            ),




          ):ChangeNotifierProvider(
              create: (context)=>GoogleSignInProvider(),
              child: const LoginScreen()
          );
        }
        else{
          return const Center(child: CircularProgressIndicator());
        }


      },

    );
  }
}
