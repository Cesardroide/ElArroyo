// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DayModelAdapter extends TypeAdapter<DayModel> {
  @override
  final int typeId = 4;

  @override
  DayModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DayModel(
      id: fields[0] as String,
      dayName: fields[1] as String,
      status: fields[2] as DayStatus,
      tasks: (fields[3] as List).cast<String>(),
      date: fields[4] as DateTime,
      daysUntilFight: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, DayModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.dayName)
      ..writeByte(2)
      ..write(obj.status)
      ..writeByte(3)
      ..write(obj.tasks)
      ..writeByte(4)
      ..write(obj.date)
      ..writeByte(5)
      ..write(obj.daysUntilFight);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CalendarModelAdapter extends TypeAdapter<CalendarModel> {
  @override
  final int typeId = 5;

  @override
  CalendarModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CalendarModel(
      id: fields[0] as String,
      galloName: fields[1] as String,
      icon: fields[2] as String,
      fightDate: fields[3] as DateTime,
      createdAt: fields[4] as DateTime,
      isActive: fields[5] as bool,
      days: (fields[6] as List).cast<DayModel>(),
      totalDays: fields[7] as int,
      currentDay: fields[8] as int,
      notes: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, CalendarModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.galloName)
      ..writeByte(2)
      ..write(obj.icon)
      ..writeByte(3)
      ..write(obj.fightDate)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.isActive)
      ..writeByte(6)
      ..write(obj.days)
      ..writeByte(7)
      ..write(obj.totalDays)
      ..writeByte(8)
      ..write(obj.currentDay)
      ..writeByte(9)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CalendarModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DayStatusAdapter extends TypeAdapter<DayStatus> {
  @override
  final int typeId = 3;

  @override
  DayStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return DayStatus.completed;
      case 1:
        return DayStatus.today;
      case 2:
        return DayStatus.pending;
      default:
        return DayStatus.completed;
    }
  }

  @override
  void write(BinaryWriter writer, DayStatus obj) {
    switch (obj) {
      case DayStatus.completed:
        writer.writeByte(0);
        break;
      case DayStatus.today:
        writer.writeByte(1);
        break;
      case DayStatus.pending:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
