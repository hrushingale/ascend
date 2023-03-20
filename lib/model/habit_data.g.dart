// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HabitDataAdapter extends TypeAdapter<HabitData> {
  @override
  final int typeId = 0;

  @override
  HabitData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HabitData()
      ..title = fields[0] as String
      ..musicData = fields[1] as MusicData
      ..fav = fields[2] as bool
      ..startDate = fields[3] as DateTime
      ..endDate = fields[4] as DateTime
      ..dateCreated = fields[5] as DateTime
      ..category = fields[6] as int
      ..repeats = fields[7] as int
      ..weekly = (fields[8] as List).cast<String>()
      ..completed = fields[9] as bool
      ..notes = fields[10] as String
      ..daily = fields[11] as int;
  }

  @override
  void write(BinaryWriter writer, HabitData obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.musicData)
      ..writeByte(2)
      ..write(obj.fav)
      ..writeByte(3)
      ..write(obj.startDate)
      ..writeByte(4)
      ..write(obj.endDate)
      ..writeByte(5)
      ..write(obj.dateCreated)
      ..writeByte(6)
      ..write(obj.category)
      ..writeByte(7)
      ..write(obj.repeats)
      ..writeByte(8)
      ..write(obj.weekly)
      ..writeByte(9)
      ..write(obj.completed)
      ..writeByte(10)
      ..write(obj.notes)
      ..writeByte(11)
      ..write(obj.daily);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HabitDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
