import 'package:uuid/uuid.dart';
import '../core/database/boxes.dart';
import '../models/calendar_model.dart';

/// Servicio para gestionar calendarios de postura
class CalendarService {
  static final _uuid = Uuid();

  // ==========================================
  // CREATE - Crear calendario
  // ==========================================
  
  /// Crear un nuevo calendario
  static Future<CalendarModel> createCalendar({
    required String galloName,
    required String icon,
    required DateTime fightDate,
    required int totalDays,
    String? notes,
  }) async {
    // Generar días del calendario
    final days = _generateDays(fightDate, totalDays);

    final calendar = CalendarModel(
      id: _uuid.v4(),
      galloName: galloName,
      icon: icon,
      fightDate: fightDate,
      createdAt: DateTime.now(),
      isActive: true,
      days: days,
      totalDays: totalDays,
      currentDay: _calculateCurrentDay(fightDate, totalDays),
      notes: notes,
    );

    final box = Boxes.getCalendars();
    await box.put(calendar.id, calendar);
    
    return calendar;
  }

  /// Generar lista de días para el calendario
  static List<DayModel> _generateDays(DateTime fightDate, int totalDays) {
    final days = <DayModel>[];
    final today = DateTime.now();
    
    for (int i = totalDays; i > 0; i--) {
      final dayDate = fightDate.subtract(Duration(days: i));
      final daysUntilFight = -i;
      
      // Determinar status del día
      DayStatus status;
      if (dayDate.isBefore(today) && 
          dayDate.day != today.day) {
        status = DayStatus.completed;
      } else if (dayDate.day == today.day && 
                 dayDate.month == today.month && 
                 dayDate.year == today.year) {
        status = DayStatus.today;
      } else {
        status = DayStatus.pending;
      }

      final day = DayModel(
        id: _uuid.v4(),
        dayName: _formatDayName(dayDate, daysUntilFight, status),
        status: status,
        tasks: _getDefaultTasksForDay(i, totalDays),
        date: dayDate,
        daysUntilFight: daysUntilFight,
      );

      days.add(day);
    }

    return days;
  }

  /// Formatear nombre del día
  static String _formatDayName(DateTime date, int daysUntilFight, DayStatus status) {
    final weekdays = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
    final weekday = weekdays[date.weekday - 1];
    
    if (status == DayStatus.today) {
      return '$weekday $daysUntilFight (HOY)';
    }
    return '$weekday $daysUntilFight';
  }

  /// Tareas por defecto según el día
  static List<String> _getDefaultTasksForDay(int dayNumber, int totalDays) {
    // Fase del calendario (Cuida, Tapa, Suelta)
    if (dayNumber <= totalDays ~/ 3) {
      // FASE CUIDA (primeros días)
      return [
        'Comida: Huevo + avena',
        'Ejercicio: 15 min',
        'Peso: Registrar',
      ];
    } else if (dayNumber <= (totalDays * 2) ~/ 3) {
      // FASE TAPA (días medios)
      return [
        'Comida: Atún + manzana',
        'Inyección: Vitamina B (0.5 ml IM)',
        'Ejercicio: 20 min',
        'Registrar peso',
      ];
    } else {
      // FASE SUELTA (días finales)
      return [
        'Comida: Sardina + zanahoria',
        'Ejercicio: 25 min',
        'Revisar plumas',
        'Inyección: Según calendario',
      ];
    }
  }

  /// Calcular día actual del calendario
  static int _calculateCurrentDay(DateTime fightDate, int totalDays) {
    final today = DateTime.now();
    final startDate = fightDate.subtract(Duration(days: totalDays));
    final daysPassed = today.difference(startDate).inDays;
    
    if (daysPassed < 0) return 0;
    if (daysPassed > totalDays) return totalDays;
    return daysPassed;
  }

  // ==========================================
  // READ - Leer calendarios
  // ==========================================
  
  /// Obtener todos los calendarios
  static List<CalendarModel> getAllCalendars() {
    final box = Boxes.getCalendars();
    return box.values.toList();
  }

  /// Obtener calendarios activos
  static List<CalendarModel> getActiveCalendars() {
    final box = Boxes.getCalendars();
    return box.values
        .where((calendar) => calendar.isActive)
        .toList();
  }

  /// Obtener calendario activo principal
  static CalendarModel? getMainActiveCalendar() {
    final activeCalendars = getActiveCalendars();
    return activeCalendars.isNotEmpty ? activeCalendars.first : null;
  }

  /// Obtener calendario por ID
  static CalendarModel? getCalendarById(String id) {
    final box = Boxes.getCalendars();
    return box.get(id);
  }

  /// Obtener calendarios archivados
  static List<CalendarModel> getArchivedCalendars() {
    final box = Boxes.getCalendars();
    return box.values
        .where((calendar) => !calendar.isActive)
        .toList();
  }

  // ==========================================
  // UPDATE - Actualizar calendario
  // ==========================================
  
  /// Actualizar información del calendario
  static Future<void> updateCalendar({
    required String calendarId,
    String? galloName,
    String? icon,
    DateTime? fightDate,
    bool? isActive,
    String? notes,
  }) async {
    final box = Boxes.getCalendars();
    final calendar = box.get(calendarId);
    
    if (calendar != null) {
      final updatedCalendar = calendar.copyWith(
        galloName: galloName,
        icon: icon,
        fightDate: fightDate,
        isActive: isActive,
        notes: notes,
      );
      await box.put(calendarId, updatedCalendar);
    }
  }

  /// Marcar día como completado
  static Future<void> markDayAsCompleted(
    String calendarId,
    String dayId,
  ) async {
    final box = Boxes.getCalendars();
    final calendar = box.get(calendarId);
    
    if (calendar != null) {
      final updatedDays = calendar.days.map((day) {
        if (day.id == dayId) {
          return day.copyWith(status: DayStatus.completed);
        }
        return day;
      }).toList();

      final updatedCalendar = calendar.copyWith(days: updatedDays);
      await box.put(calendarId, updatedCalendar);
    }
  }

  /// Actualizar tareas de un día específico
  static Future<void> updateDayTasks(
    String calendarId,
    String dayId,
    List<String> newTasks,
  ) async {
    final box = Boxes.getCalendars();
    final calendar = box.get(calendarId);
    
    if (calendar != null) {
      final updatedDays = calendar.days.map((day) {
        if (day.id == dayId) {
          return day.copyWith(tasks: newTasks);
        }
        return day;
      }).toList();

      final updatedCalendar = calendar.copyWith(days: updatedDays);
      await box.put(calendarId, updatedCalendar);
    }
  }

  /// Activar/Desactivar calendario
  static Future<void> toggleCalendarActive(String calendarId) async {
    final box = Boxes.getCalendars();
    final calendar = box.get(calendarId);
    
    if (calendar != null) {
      final updatedCalendar = calendar.copyWith(
        isActive: !calendar.isActive,
      );
      await box.put(calendarId, updatedCalendar);
    }
  }

  /// Avanzar al siguiente día
  static Future<void> advanceToNextDay(String calendarId) async {
    final box = Boxes.getCalendars();
    final calendar = box.get(calendarId);
    
    if (calendar != null && calendar.currentDay < calendar.totalDays) {
      final updatedCalendar = calendar.copyWith(
        currentDay: calendar.currentDay + 1,
      );
      await box.put(calendarId, updatedCalendar);
    }
  }

  // ==========================================
  // DELETE - Eliminar calendario
  // ==========================================
  
  /// Eliminar un calendario por ID
  static Future<void> deleteCalendar(String calendarId) async {
    final box = Boxes.getCalendars();
    await box.delete(calendarId);
  }

  /// Archivar calendario (marcar como inactivo)
  static Future<void> archiveCalendar(String calendarId) async {
    await updateCalendar(calendarId: calendarId, isActive: false);
  }

  /// Eliminar calendarios archivados
  static Future<void> deleteArchivedCalendars() async {
    final box = Boxes.getCalendars();
    final archivedCalendars = box.values
        .where((calendar) => !calendar.isActive)
        .toList();
    
    for (var calendar in archivedCalendars) {
      await box.delete(calendar.id);
    }
  }

  /// Eliminar todos los calendarios
  static Future<void> deleteAllCalendars() async {
    final box = Boxes.getCalendars();
    await box.clear();
  }

  // ==========================================
  // UTILIDADES
  // ==========================================
  
  /// Contar calendarios totales
  static int getTotalCalendarsCount() {
    return Boxes.getCalendars().length;
  }

  /// Contar calendarios activos
  static int getActiveCalendarsCount() {
    return getActiveCalendars().length;
  }

  /// Verificar si hay calendario activo
  static bool hasActiveCalendar() {
    return getActiveCalendarsCount() > 0;
  }

  /// Obtener el día actual de un calendario
  static DayModel? getCurrentDay(String calendarId) {
    final calendar = getCalendarById(calendarId);
    if (calendar == null) return null;

    return calendar.days.firstWhere(
      (day) => day.status == DayStatus.today,
      orElse: () => calendar.days.first,
    );
  }

  /// Inicializar calendario de ejemplo
  static Future<void> initializeDefaultCalendar() async {
    // Solo si no hay calendarios
    if (getTotalCalendarsCount() > 0) return;

    final fightDate = DateTime.now().add(Duration(days: 13));
    
    await createCalendar(
      galloName: 'Gallo Rojo',
      icon: '🐓',
      fightDate: fightDate,
      totalDays: 21,
      notes: 'Calendario de ejemplo para pelea',
    );
  }
}