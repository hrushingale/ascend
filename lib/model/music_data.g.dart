// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MusicDataAdapter extends TypeAdapter<MusicData> {
  @override
  final int typeId = 1;

  @override
  MusicData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MusicData()
      ..title = fields[0] as String
      ..imageURL = fields[1] as String
      ..soundURL = fields[2] as String
      ..type = fields[3] as String
      ..fav = fields[4] as bool;
  }

  @override
  void write(BinaryWriter writer, MusicData obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.imageURL)
      ..writeByte(2)
      ..write(obj.soundURL)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.fav);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
