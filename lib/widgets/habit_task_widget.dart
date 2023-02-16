import 'package:ascend/model/habit_data.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';


class HabitTaskWidget extends StatelessWidget {
  HabitData habitData;
  HabitTaskWidget({Key? key,required this.habitData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 80,
      decoration: BoxDecoration(
        color: HexColor("#ED944D"),
        borderRadius: BorderRadius.circular(10),

      ),
      alignment: Alignment.center,
      child: Text(habitData.title),
    );
  }
}
