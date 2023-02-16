

import 'package:ascend/model/habit_data.dart';
import 'package:ascend/model/music_data.dart';
import 'package:hive/hive.dart';




class Boxes{


  static Box<HabitData> getTasksAndHabits()=>Hive.box('tasks-habits');


  static Box<MusicData> getMusicData()=>Hive.box('music');


  static Box<MusicData> getFavorites()=>Hive.box('favorites');

}