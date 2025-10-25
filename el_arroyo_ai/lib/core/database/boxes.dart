import 'package:hive/hive.dart';
import '../../models/task_model.dart';
import '../../models/medicine_model.dart';
import '../../models/calendar_model.dart';

/// Acceso rápido a los boxes de Hive
class Boxes {
  // Box de tareas
  static Box<TaskModel> getTasks() => Hive.box<TaskModel>('tasks');

  // Box de medicamentos
  static Box<MedicineModel> getMedicines() => Hive.box<MedicineModel>('medicines');

  // Box de calendarios
  static Box<CalendarModel> getCalendars() => Hive.box<CalendarModel>('calendars');

  // Box de configuraciones
  static Box getSettings() => Hive.box('settings');
}