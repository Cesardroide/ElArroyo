import 'package:hive_flutter/hive_flutter.dart';
import '../../models/task_model.dart';
import '../../models/medicine_model.dart';
import '../../models/calendar_model.dart';

/// Configuración inicial de Hive
class HiveConfig {
  static Future<void> init() async {
    // Inicializar Hive para Flutter
    await Hive.initFlutter();

    // Registrar adapters
    Hive.registerAdapter(TaskModelAdapter());
    Hive.registerAdapter(MedicineModelAdapter());
    Hive.registerAdapter(MedicineStatusAdapter());
    Hive.registerAdapter(CalendarModelAdapter());
    Hive.registerAdapter(DayModelAdapter());
    Hive.registerAdapter(DayStatusAdapter());

    // Abrir boxes
    await Hive.openBox<TaskModel>('tasks');
    await Hive.openBox<MedicineModel>('medicines');
    await Hive.openBox<CalendarModel>('calendars');
    await Hive.openBox('settings'); // Para configuraciones generales
  }

  /// Cerrar todos los boxes (llamar al cerrar la app)
  static Future<void> close() async {
    await Hive.close();
  }

  /// Limpiar toda la base de datos (útil para testing)
  static Future<void> clearAll() async {
    await Hive.box<TaskModel>('tasks').clear();
    await Hive.box<MedicineModel>('medicines').clear();
    await Hive.box<CalendarModel>('calendars').clear();
    await Hive.box('settings').clear();
  }
}