import 'package:ascend/model/music_data.dart';
import 'package:hive/hive.dart';
part 'habit_data.g.dart';

@HiveType(typeId: 0)
class HabitData extends HiveObject{

  @HiveField(0)
  String title="";

  @HiveField(1)
  MusicData musicData=MusicData() ..title="Song Title"
    ..imageURL="images/playerscreen/player_bg.svg"
    ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92";


  @HiveField(2)
  bool fav=false;

  @HiveField(3)
  DateTime startDate=DateTime.now();

  @HiveField(4)
  DateTime endDate=DateTime.now();

  @HiveField(5)
  DateTime dateCreated=DateTime.now();

  @HiveField(6)
  int category=-1;

  @HiveField(7)
  int repeats=-1;

  @HiveField(8)
  List<String> weekly=[];

  @HiveField(9)
  bool completed=false;

  @HiveField(10)
  String notes="";

  @HiveField(11)
  int daily=0; //0: not a daily task, 1: daily task

}