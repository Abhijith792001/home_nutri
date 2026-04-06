// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_summary.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DaySummaryAdapter extends TypeAdapter<DaySummary> {
  @override
  final int typeId = 1;

  @override
  DaySummary read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DaySummary(
      dateKey: fields[0] as String,
      waterGlasses: fields[1] as int,
      stepGoal: fields[2] as int,
      calorieGoal: fields[3] as int,
    );
  }

  @override
  void write(BinaryWriter writer, DaySummary obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.dateKey)
      ..writeByte(1)
      ..write(obj.waterGlasses)
      ..writeByte(2)
      ..write(obj.stepGoal)
      ..writeByte(3)
      ..write(obj.calorieGoal);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DaySummaryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
