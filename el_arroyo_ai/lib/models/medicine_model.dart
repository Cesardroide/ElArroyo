import 'package:hive/hive.dart';

part 'medicine_model.g.dart';

@HiveType(typeId: 1)
enum MedicineStatus {
  @HiveField(0)
  sufficient, // Suficiente
  
  @HiveField(1)
  little, // Poco
  
  @HiveField(2)
  none, // No tengo
}

@HiveType(typeId: 2)
class MedicineModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  MedicineStatus status;

  @HiveField(3)
  String icon;

  @HiveField(4)
  String? description;

  @HiveField(5)
  String? dosage; // Dosis recomendada

  @HiveField(6)
  DateTime createdAt;

  @HiveField(7)
  DateTime? lastUpdated;

  MedicineModel({
    required this.id,
    required this.name,
    required this.status,
    required this.icon,
    this.description,
    this.dosage,
    required this.createdAt,
    this.lastUpdated,
  });

  // Método para actualizar estado
  MedicineModel copyWith({
    String? id,
    String? name,
    MedicineStatus? status,
    String? icon,
    String? description,
    String? dosage,
    DateTime? createdAt,
    DateTime? lastUpdated,
  }) {
    return MedicineModel(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      icon: icon ?? this.icon,
      description: description ?? this.description,
      dosage: dosage ?? this.dosage,
      createdAt: createdAt ?? this.createdAt,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  // Convertir a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'status': status.toString(),
      'icon': icon,
      'description': description,
      'dosage': dosage,
      'createdAt': createdAt.toIso8601String(),
      'lastUpdated': lastUpdated?.toIso8601String(),
    };
  }

  // Crear desde Map
  factory MedicineModel.fromMap(Map<String, dynamic> map) {
    return MedicineModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      status: _statusFromString(map['status']),
      icon: map['icon'] ?? '💊',
      description: map['description'],
      dosage: map['dosage'],
      createdAt: DateTime.parse(map['createdAt']),
      lastUpdated: map['lastUpdated'] != null 
          ? DateTime.parse(map['lastUpdated']) 
          : null,
    );
  }

  static MedicineStatus _statusFromString(String status) {
    switch (status) {
      case 'MedicineStatus.sufficient':
        return MedicineStatus.sufficient;
      case 'MedicineStatus.little':
        return MedicineStatus.little;
      case 'MedicineStatus.none':
        return MedicineStatus.none;
      default:
        return MedicineStatus.none;
    }
  }
}