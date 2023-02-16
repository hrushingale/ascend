

import 'package:hive/hive.dart';
part 'sleep_schedule_data.g.dart';

@HiveType(typeId: 2)
class SleepScheduleData extends HiveObject{
  @HiveField(0)
  DateTime dateTime=DateTime.now();

  @HiveField(1)
  DateTime? wakeUpTime;

  @HiveField(2)
  DateTime? sleepTime;


}