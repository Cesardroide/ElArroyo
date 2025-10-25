// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medicine_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MedicineModelAdapter extends TypeAdapter<MedicineModel> {
  @override
  final int typeId = 2;

  @override
  MedicineModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MedicineModel(
      id: fields[0] as String,
      name: fields[1] as String,
      status: fields[2] as MedicineStatus,
      icon: fields[3] as String,
      description: fields[4] as String?,
      dosage: fields[5] as String?,
      createdAt: fields[6] as DateTime,
      lastUpdated: fields[7] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, MedicineModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.status)
      ..writeByte(3)
      ..write(obj.icon)
      ..writeByte(4)
      ..write(obj.description)
      ..writeByte(5)
      ..write(obj.dosage)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.lastUpdated);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MedicineModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MedicineStatusAdapter extends TypeAdapter<MedicineStatus> {
  @override
  final int typeId = 1;

  @override
  MedicineStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return MedicineStatus.sufficient;
      case 1:
        return MedicineStatus.little;
      case 2:
        return MedicineStatus.none;
      default:
        return MedicineStatus.sufficient;
    }
  }

  @override
  void write(BinaryWriter writer, MedicineStatus obj) {
    switch (obj) {
      case MedicineStatus.sufficient:
        writer.writeByte(0);
        break;
      case MedicineStatus.little:
        writer.writeByte(1);
        break;
      case MedicineStatus.none:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MedicineStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
