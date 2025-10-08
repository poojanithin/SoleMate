// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sock_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SockAdapter extends TypeAdapter<Sock> {
  @override
  final int typeId = 0;

  @override
  Sock read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Sock(
      id: fields[0] as String,
      name: fields[1] as String,
      emoji: fields[2] as String?,
      imagePath: fields[3] as String?,
      isPaired: fields[4] as bool,
      dateAdded: fields[5] as DateTime,
      notes: fields[6] as String?,
      reunionCount: fields[7] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Sock obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.emoji)
      ..writeByte(3)
      ..write(obj.imagePath)
      ..writeByte(4)
      ..write(obj.isPaired)
      ..writeByte(5)
      ..write(obj.dateAdded)
      ..writeByte(6)
      ..write(obj.notes)
      ..writeByte(7)
      ..write(obj.reunionCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SockAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
