// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FeiManCardAdapter extends TypeAdapter<FeiManCard> {
  @override
  final int typeId = 0;

  @override
  FeiManCard read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FeiManCard(
      id: fields[0] as String,
      topic: fields[1] as String,
      explanation: fields[2] as String,
      analogy: fields[3] as String,
      keyPoints: (fields[4] as List).cast<String>(),
      templateId: fields[5] as String,
      backgroundColor: fields[6] as String,
      createdAt: fields[7] as DateTime?,
      updatedAt: fields[8] as DateTime?,
      shareCount: fields[9] as int,
    );
  }

  @override
  void write(BinaryWriter writer, FeiManCard obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.topic)
      ..writeByte(2)
      ..write(obj.explanation)
      ..writeByte(3)
      ..write(obj.analogy)
      ..writeByte(4)
      ..write(obj.keyPoints)
      ..writeByte(5)
      ..write(obj.templateId)
      ..writeByte(6)
      ..write(obj.backgroundColor)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.updatedAt)
      ..writeByte(9)
      ..write(obj.shareCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FeiManCardAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
