

import 'package:ascend/model/habit_data.dart';
import 'package:ascend/model/music_data.dart';
import 'package:hive/hive.dart';
part 'history_data.g.dart';

@HiveType(typeId: 3)
class HistoryData extends HiveObject{
  @HiveField(0)
  DateTime dateTime=DateTime.now();

  @HiveField(1)
  HabitData? habitData;

  @HiveField(2)
  MusicData? musicData;
}
