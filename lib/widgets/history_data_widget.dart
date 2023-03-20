import 'package:ascend/data/fonts.dart';
import 'package:ascend/model/history_data.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:intl/intl.dart';

class HistoryDataWidget extends StatelessWidget {
  HistoryData historyData;
  DateFormat dateFormat=DateFormat('HH:MM');
  HistoryDataWidget({Key? key,required this.historyData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 60,

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 50,height: 50,decoration: BoxDecoration(color: HexColor("#FFE0BC"),borderRadius: BorderRadius.circular(10)),),
          SizedBox(width: 10,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                historyData.musicData!=null?historyData.musicData!.title:historyData.habitData!.title,
                style: TextStyle(
                  fontFamily: bold,
                  fontSize: 15
                ),


              ),
              SizedBox(height: 10,),
              Text(
                dateFormat.format(historyData.dateTime),
                style: TextStyle(
                    fontFamily: bold,
                    fontSize: 14,
                  color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.9)
                ),


              )
            ],
          )

        ],
      ),


    );
  }
}
