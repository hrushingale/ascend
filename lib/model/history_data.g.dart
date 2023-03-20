// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HistoryDataAdapter extends TypeAdapter<HistoryData> {
  @override
  final int typeId = 3;

  @override
  HistoryData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HistoryData()
      ..dateTime = fields[0] as DateTime
      ..habitData = fields[1] as HabitData?
      ..musicData = fields[2] as MusicData?;
  }

  @override
  void write(BinaryWriter writer, HistoryData obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.dateTime)
      ..writeByte(1)
      ..write(obj.habitData)
      ..writeByte(2)
      ..write(obj.musicData);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HistoryDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
