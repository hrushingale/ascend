// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_schedule_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SleepScheduleDataAdapter extends TypeAdapter<SleepScheduleData> {
  @override
  final int typeId = 2;

  @override
  SleepScheduleData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SleepScheduleData()
      ..dateTime = fields[0] as DateTime
      ..wakeUpTime = fields[1] as DateTime?
      ..sleepTime = fields[2] as DateTime?;
  }

  @override
  void write(BinaryWriter writer, SleepScheduleData obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.dateTime)
      ..writeByte(1)
      ..write(obj.wakeUpTime)
      ..writeByte(2)
      ..write(obj.sleepTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SleepScheduleDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
