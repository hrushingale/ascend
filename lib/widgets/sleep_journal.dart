import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/habit_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hexcolor/hexcolor.dart';

class SleepJournal extends StatefulWidget {
  HabitData habitData;
  SleepJournal({Key? key,required this.habitData}) : super(key: key);

  @override
  State<SleepJournal> createState() => _SleepJournalState();
}

class _SleepJournalState extends State<SleepJournal> {

  TextEditingController note=TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    note.text=widget.habitData.notes;

    note.addListener(() {setState(() {

    });});
  }

  void saveJournal(){
    if(note.text.isNotEmpty){

      widget.habitData.notes=note.text;
      widget.habitData.completed=true;
      widget.habitData.save();
    }
    else{
      Fluttertoast.showToast(
          msg: "Text field is empty!",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.grey,
          textColor: Colors.white,
          fontSize: 16.0
      );

    }
    print("journal saved");
  }




  @override
  Widget build(BuildContext context) {
    return Container(

      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height*0.45,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),
        color: HexColor("#191927")
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text("Sleep Journal",
          style: TextStyle(
            fontFamily: bold,
            fontSize: 18,
            color: Colors.white
          ),
          ),

          SizedBox(height: 10,),
          TextField(
            controller: note,
            cursorColor: HexColor("#DADADA"),
            minLines: 4,
            maxLines: 5,

            style: TextStyle(
                fontFamily: semiBold,
                fontSize: 20,
                color: HexColor("#E6E6EC")
            ),


            decoration: InputDecoration(
                fillColor: HexColor("#010315"),
                filled: false,
                hintText: 'Notes',
                // labelText: 'Notes',
                // labelStyle: TextStyle(
                //     fontFamily: semiBold,
                //     fontSize: 20,
                //     color: HexColor("#E6E6EC")
                // ),
                hintStyle: TextStyle(
                    fontFamily: semiBold,
                    fontSize: 20,
                    color: HexColor("#E6E6EC").withOpacity(0.75)
                ),

                focusColor: HexColor("#DADADA"),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: HexColor("#DADADA"))
                ),

                // enabledBorder: OutlineInputBorder(
                //     borderSide: BorderSide(color: HexColor("#DADADA"))
                // ),

                suffixIcon: note.text.isEmpty?
                Tooltip(

                  showDuration: Duration(seconds: 5),
                  decoration: BoxDecoration(

                      color: HexColor("#2D2C2C"),
                      borderRadius: BorderRadius.circular(10)
                  ),

                  textStyle: TextStyle(
                      fontSize: 12,
                      fontFamily: regular,
                      color: HexColor("#D9D9D9")
                  ),
                  triggerMode: TooltipTriggerMode.tap,
                  message: "How was your sleep quality last night?\nHow long did it take for you to fall asleep?\nDid you wake up refreshed and energised?",
                  child:

                    Padding(

                        padding: EdgeInsets.only(bottom:60),
                        child: SvgPicture.asset("images/homescreen/question-mark.svg")),



                )

                    :Padding(
                  padding: EdgeInsets.only(bottom:60),
                      child: IconButton(icon:Icon(Icons.close,color: HexColor("#DADADA"),),onPressed: (){note.clear();},
                ),
                    ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
            ),
          ),
          SizedBox(height: 10,),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 45,
            child: ElevatedButton(
                onPressed: (){
                  saveJournal();
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                    primary: HexColor("#F37E31"),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                    )
                ),
                child: Text("Continue",
                  style: TextStyle(
                      fontFamily: semiBold,
                      color: HexColor("#E6E6EC"),
                      fontSize: 18
                  ),


                )
            ),
          )

        ],
      ),
    );
  }
}
