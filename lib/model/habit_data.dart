import 'package:ascend/model/music_data.dart';
import 'package:hive/hive.dart';
part 'habit_data.g.dart';

@HiveType(typeId: 0)
class HabitData extends HiveObject{

  @HiveField(0)
  String title="";

  @HiveField(1)
  MusicData musicData=MusicData()..soundURL=""..fav=false..imageURL=""..title=""..type="";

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




}