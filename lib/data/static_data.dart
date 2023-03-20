import '../model/habit_data.dart';
import '../model/music_data.dart';

HabitData morningMeditation=HabitData()
  ..title="Morning Meditation"
    ..category=0
    ..daily=1;

HabitData sleepJournal=HabitData()
  ..title="Sleep Journal"
  ..category=0
  ..daily=1;

HabitData focus=HabitData()
  ..title="Focus"
  ..daily=1
  ..category=1;

HabitData relax=HabitData()
  ..title="Relax"
  ..daily=1
  ..category=1;

HabitData sleep=HabitData()
  ..title="Sleep Music"
  ..daily=1
  ..category=2;


MusicData defaultMusic=MusicData() ..title="Song Title"
  ..imageURL="images/playerscreen/player_bg.svg"
  ..soundURL= "https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep%20sounds%2Fmountain_stream.mp3?alt=media&token=0f072148-e6ff-41ea-a3e1-a6c01b8c8f92";
