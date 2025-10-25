import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String time;

  @HiveField(3)
  bool isCompleted;

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  String? calendarId;

  TaskModel({
    required this.id,
    required this.title,
    required this.time,
    this.isCompleted = false,
    required this.createdAt,
    this.calendarId,
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? time,
    bool? isCompleted,
    DateTime? createdAt,
    String? calendarId,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      calendarId: calendarId ?? this.calendarId,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'time': time,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'calendarId': calendarId,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      time: map['time'] ?? '',
      isCompleted: map['isCompleted'] ?? false,
      createdAt: DateTime.parse(map['createdAt']),
      calendarId: map['calendarId'],
    );
  }
}