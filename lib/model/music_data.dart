import 'package:hive/hive.dart';
part 'music_data.g.dart';

@HiveType(typeId: 1)
class MusicData extends HiveObject{

  @HiveField(0)
  String title="";

  @HiveField(1)
  String imageURL="";

  @HiveField(2)
  String soundURL="";

  @HiveField(3)
  String type="meditate"; //meditate,focus,relax,sleep

  @HiveField(4)
  bool fav=false;


}