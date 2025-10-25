import 'package:hive/hive.dart';

part 'calendar_model.g.dart';

@HiveType(typeId: 3)
enum DayStatus {
  @HiveField(0)
  completed,
  
  @HiveField(1)
  today,
  
  @HiveField(2)
  pending,
}

@HiveType(typeId: 4)
class DayModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String dayName; // "Lun -14", "Mar -13 (HOY)", etc.

  @HiveField(2)
  DayStatus status;

  @HiveField(3)
  List<String> tasks;

  @HiveField(4)
  DateTime date;

  @HiveField(5)
  int daysUntilFight; // -14, -13, etc.

  DayModel({
    required this.id,
    required this.dayName,
    required this.status,
    required this.tasks,
    required this.date,
    required this.daysUntilFight,
  });

  DayModel copyWith({
    String? id,
    String? dayName,
    DayStatus? status,
    List<String>? tasks,
    DateTime? date,
    int? daysUntilFight,
  }) {
    return DayModel(
      id: id ?? this.id,
      dayName: dayName ?? this.dayName,
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      date: date ?? this.date,
      daysUntilFight: daysUntilFight ?? this.daysUntilFight,
    );
  }
}

@HiveType(typeId: 5)
class CalendarModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String galloName; // "Gallo Rojo"

  @HiveField(2)
  String icon; // "🐓"

  @HiveField(3)
  DateTime fightDate; // Fecha de la pelea

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  bool isActive; // Calendario activo o no

  @HiveField(6)
  List<DayModel> days; // Lista de días del calendario

  @HiveField(7)
  int totalDays; // 21, 30, etc.

  @HiveField(8)
  int currentDay; // Día actual (ej: 8 de 21)

  @HiveField(9)
  String? notes; // Notas adicionales

  CalendarModel({
    required this.id,
    required this.galloName,
    required this.icon,
    required this.fightDate,
    required this.createdAt,
    this.isActive = true,
    required this.days,
    required this.totalDays,
    required this.currentDay,
    this.notes,
  });

  // Calcular progreso
  double get progress => currentDay / totalDays;

  // Días restantes
  int get daysRemaining => totalDays - currentDay;

  // Porcentaje completado
  int get percentageCompleted => ((currentDay / totalDays) * 100).round();

  CalendarModel copyWith({
    String? id,
    String? galloName,
    String? icon,
    DateTime? fightDate,
    DateTime? createdAt,
    bool? isActive,
    List<DayModel>? days,
    int? totalDays,
    int? currentDay,
    String? notes,
  }) {
    return CalendarModel(
      id: id ?? this.id,
      galloName: galloName ?? this.galloName,
      icon: icon ?? this.icon,
      fightDate: fightDate ?? this.fightDate,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
      days: days ?? this.days,
      totalDays: totalDays ?? this.totalDays,
      currentDay: currentDay ?? this.currentDay,
      notes: notes ?? this.notes,
    );
  }

  // Convertir a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'galloName': galloName,
      'icon': icon,
      'fightDate': fightDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'isActive': isActive,
      'days': days.map((d) => {
        'id': d.id,
        'dayName': d.dayName,
        'status': d.status.toString(),
        'tasks': d.tasks,
        'date': d.date.toIso8601String(),
        'daysUntilFight': d.daysUntilFight,
      }).toList(),
      'totalDays': totalDays,
      'currentDay': currentDay,
      'notes': notes,
    };
  }
}