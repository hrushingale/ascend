import 'package:ascend/model/music_data.dart';
import 'package:ascend/model/sleep_schedule_data.dart';

List<MusicData> musicData=[
  MusicData()
  ..title="abc"..type="Meditate"
    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",
  MusicData()
    ..title="abc1"..type="Meditate"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc2"..type="Meditate"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc3"..type="Meditate"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc4"..type="Focus"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc5"..type="Focus"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc6"..type="Focus"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc7"..type="Focus"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc8"..type="Relax"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc9"..type="Relax"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc10"..type="Relax"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc11"..type="Relax"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc12"..type="Sleep"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc13"..type="Sleep"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc14"..type="Sleep"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",

  MusicData()
    ..title="abc15"..type="Sleep"    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92",




];


DateTime today=DateTime.now();

List<SleepScheduleData> sleepScheduleDummy=[

  SleepScheduleData()
  ..dateTime=today
  ..wakeUpTime=DateTime(today.year,today.month,today.day,9,0,0)

  ..sleepTime=DateTime(today.year,today.month,today.day,23,0,0),


  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 1))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,7,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,21,0,0),


  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 2))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,6,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,22,0,0),


  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 3))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,10,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,22,0,0),

  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 4))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,7,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,21,0,0),


  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 5))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,6,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,22,0,0),


  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 6))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,10,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,22,0,0),


  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 7))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,7,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,21,0,0),


  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 8))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,6,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,22,0,0),


  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 9))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,10,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,22,0,0),

  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 10))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,10,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,22,0,0),

  SleepScheduleData()
    ..dateTime=today.add(Duration(days: 11))
    ..wakeUpTime=DateTime(today.year,today.month,today.day,10,0,0)

    ..sleepTime=DateTime(today.year,today.month,today.day,22,0,0),

];