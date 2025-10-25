import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/router/app_router.dart';
import '../../shared/widgets/glass_card.dart';
import '../../shared/widgets/app_bottom_nav.dart';
import '../../shared/widgets/safe_back_button.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Stack(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  _buildHeader(context),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(
                        left: AppStyles.paddingL,
                        right: AppStyles.paddingL,
                        bottom: 120,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoCard(),
                          const SizedBox(height: AppStyles.paddingL),
                          _buildSectionTitle('Semana 2 (Cuida)'),
                          _buildDayCard(
                            context,
                            'Lun -14',
                            DayStatus.completed,
                            [
                              'Comida: Huevo + avena',
                              'Ejercicio: 20 min',
                              'Peso: 2.1 kg',
                            ],
                          ),
                          _buildDayCard(
                            context,
                            'Mar -13 (HOY)',
                            DayStatus.today,
                            [
                              'Comida: Atún + manzana',
                              'Inyección: Vitamina B (0.5 ml IM)',
                              'Ejercicio: 20 min',
                              'Registrar peso',
                            ],
                          ),
                          _buildDayCard(
                            context,
                            'Mié -12',
                            DayStatus.pending,
                            [
                              'Comida: Sardina + zanahoria',
                              'Ejercicio: 25 min',
                              'Revisar plumas',
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const AppBottomNav(currentRoute: AppRouter.calendar),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppStyles.paddingL),
      child: Row(
        children: [
          SafeBackButton(),
          const Spacer(),
          Text(
            'Calendario',
            style: TextStyle(
              fontSize: AppStyles.textTitleSmall,
              fontWeight: AppStyles.weightSemiBold,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: IconButton(
              icon: const Icon(Icons.edit, color: AppColors.accent),
              onPressed: () {
                // Editar calendario completo
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('🐓', style: TextStyle(fontSize: 32)),
              const SizedBox(width: AppStyles.paddingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Gallo Rojo',
                      style: TextStyle(
                        fontSize: AppStyles.textTitleMedium,
                        fontWeight: AppStyles.weightBold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Pelea: 15 Nov 2024 (día 0)',
                      style: TextStyle(
                        fontSize: AppStyles.textBodySmall,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppStyles.paddingM),
          Text(
            'Hoy: Día -13 (Fase: CUIDA)',
            style: TextStyle(
              fontSize: AppStyles.textBodySmall,
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: AppStyles.paddingM),
          // Progress bar
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.glassBorder,
              borderRadius: BorderRadius.circular(10),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.38,
              child: Container(
                decoration: BoxDecoration(
                  gradient: AppColors.progressGradient,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.5),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppStyles.paddingS),
          Text(
            '38% completado • 13 días restantes',
            style: TextStyle(
              fontSize: AppStyles.textLabelLarge,
              color: AppColors.textQuaternary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppStyles.paddingM,
        left: 5,
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: AppStyles.textSubtitleMedium,
          fontWeight: AppStyles.weightSemiBold,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildDayCard(
    BuildContext context,
    String dayName,
    DayStatus status,
    List<String> tasks,
  ) {
    Color borderColor;
    Color backgroundColor;
    String statusText;
    Color statusColor;

    switch (status) {
      case DayStatus.completed:
        borderColor = AppColors.success.withOpacity(0.3);
        backgroundColor = AppColors.success.withOpacity(0.05);
        statusText = '✓ Completado';
        statusColor = AppColors.success;
        break;
      case DayStatus.today:
        borderColor = AppColors.primary.withOpacity(0.5);
        backgroundColor = AppColors.primary.withOpacity(0.1);
        statusText = '🔵 En progreso';
        statusColor = AppColors.primary;
        break;
      case DayStatus.pending:
        borderColor = AppColors.glassBorder;
        backgroundColor = AppColors.glassBackground;
        statusText = 'Pendiente';
        statusColor = AppColors.textQuaternary;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: AppStyles.paddingM),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppStyles.radiusL),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(AppStyles.paddingM),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(AppStyles.radiusL),
              border: Border.all(
                color: borderColor,
                width: 1,
              ),
              boxShadow: status == DayStatus.today
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 30,
                      ),
                    ]
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header del día
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        dayName,
                        style: TextStyle(
                          fontSize: AppStyles.textBodyMedium,
                          fontWeight: AppStyles.weightSemiBold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: AppStyles.weightSemiBold,
                          color: statusColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppStyles.paddingS),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          _showEditDayDialog(context, dayName);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            border: Border.all(
                              color: AppColors.primary.withOpacity(0.3),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.edit,
                                size: 14,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Editar',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: AppStyles.weightSemiBold,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppStyles.paddingM),
                // Tareas
                ...tasks.map((task) => _buildTaskItem(task, status == DayStatus.completed)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTaskItem(String task, bool isCompleted) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppStyles.paddingS),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: isCompleted ? AppColors.primary : AppColors.glassBackground,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: AppColors.primary,
                width: 2,
              ),
            ),
            child: isCompleted
                ? const Icon(
                    Icons.check,
                    size: 14,
                    color: Colors.white,
                  )
                : null,
          ),
          const SizedBox(width: AppStyles.paddingM),
          Expanded(
            child: Text(
              task,
              style: TextStyle(
                fontSize: AppStyles.textBodySmall,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditDayDialog(BuildContext context, String dayName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppStyles.radiusXL),
        ),
        title: Text(
          'Editar $dayName',
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        content: const Text(
          'Función de edición (próximamente)',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}

enum DayStatus {
  completed,
  today,
  pending,
}