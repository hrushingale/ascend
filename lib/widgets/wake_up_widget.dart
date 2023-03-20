// import 'package:ascend/widgets/slidable_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:hive/hive.dart';
// import 'package:hive_flutter/hive_flutter.dart';
//
// import '../data/fonts.dart';
// import '../model/Boxes.dart';
// import '../model/habit_data.dart';
// import 'habit_task_widget.dart';
//
// class WakeUpWidget extends StatelessWidget {
//   const WakeUpWidget({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       decoration: BoxDecoration(
//           border: Border.all(color: HexColor("#DEDEDE")),
//           borderRadius: BorderRadius.circular(10)
//       ),
//
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//           Padding(
//             padding: const EdgeInsets.only(left: 10.0),
//             child: Text(
//               "Your wake up routine",
//               style: TextStyle(
//                   fontFamily: bold,
//                   fontSize: 15,
//                   color: HexColor("#FBFBFB")
//               ),
//             ),
//           ),
//           ValueListenableBuilder<Box<HabitData>>(
//
//               valueListenable: Boxes.getTasksAndHabits().listenable(),
//
//               builder: (context,box,_){
//
//                 final wakeUpHabits=box.values.where((element) =>
//
//                 element.category==0
//                 ).
//                 toList().cast<HabitData>();
//
//
//                 return
//                   Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: ListView.builder(
//                         itemCount: wakeUpHabits.length,
//                         physics: BouncingScrollPhysics(),
//                         shrinkWrap: true,
//                         itemBuilder: (context,index){
//                           final task_habit=wakeUpHabits[index];
//
//                           return Wrap(
//                             runSpacing: 500,
//                             children: [
//
//                               Slidable(
//                                   endActionPane: ActionPane(
//                                     motion: const ScrollMotion(),
//                                     extentRatio: 0.5,
//                                     children: [
//                                       Builder(builder: (context){
//                                         return GestureDetector(
//                                             onTap: (){
//
//
//
//
//
//                                             },
//                                             child: SlidableElement(icon:  Icon(Icons.edit_outlined,color: HexColor("#474747")),label: 'Edit', hexColor: hexColor,index: index)
//
//                                         );
//
//
//                                       }),
//                                       Builder(builder: (context){
//                                         return GestureDetector(
//                                             onTap: (){
//                                               task_habit.delete();
//                                               Slidable.of(context)!.close();
//                                             },
//                                             child: SlidableElement(icon: Icon(Icons.delete,color: HexColor("#474747"),),label: 'Delete', hexColor: hexColor,index: index)
//
//                                         );
//
//
//                                       })
//                                     ],
//                                   ),
//
//
//                                   child: GestureDetector(
//
//                                       onTap: (){
//                                         print(task_habit.title);
//                                         print(task_habit.startDate);
//
//                                         print(task_habit.endDate);
//
//                                       },
//
//
//                                       child: HabitTaskWidget(habitData: task_habit,hexColor: HexColor("#ED944D"),index: index)))],
//                           );
//
//
//
//                         }
//
//
//                     ),
//                   );
//
//
//
//               }),
//
//
//         ],
//       ),
//     );
//   }
// }
