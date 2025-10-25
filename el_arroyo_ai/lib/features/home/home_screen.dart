import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/router/app_router.dart';
import '../../shared/widgets/glass_card.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/app_bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Stack(
          children: [
            // Contenido principal
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Header
                  _buildHeader(),
                  
                  // Contenido scrollable
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(
                        left: AppStyles.paddingL,
                        right: AppStyles.paddingL,
                        bottom: 120, // Espacio para bottom nav
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDateCard(),
                          _buildTasksCard(context),
                          _buildActiveCalendarsCard(context),
                          _buildConsultAIButton(context),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Bottom Navigation
            const AppBottomNav(currentRoute: AppRouter.home),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(AppStyles.paddingL),
      child: Column(
        children: [
          Text(
            'El Arroyo AI',
            style: TextStyle(
              fontSize: AppStyles.textTitleLarge,
              fontWeight: AppStyles.weightBold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Tu asistente de postura inteligente',
            style: TextStyle(
              fontSize: AppStyles.textBodySmall,
              color: AppColors.textQuaternary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateCard() {
    final now = DateTime.now();
    final weekdays = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
    final months = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
    
    return GlassCard(
      child: Row(
        children: [
          Text(
            '📅',
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(width: AppStyles.paddingM),
          Text(
            'Hoy: ${weekdays[now.weekday - 1]} ${now.day} ${months[now.month - 1]}',
            style: TextStyle(
              fontSize: AppStyles.textBodyMedium,
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksCard(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tareas pendientes',
            style: TextStyle(
              fontSize: AppStyles.textSubtitleMedium,
              fontWeight: AppStyles.weightSemiBold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppStyles.paddingM),
          _buildTask(context, 'Inyectar Vitamina B', '7:00 AM', false),
          _buildTask(context, 'Ejercicio 15 min', '8:00 AM', false),
          _buildTask(context, 'Comida: Huevo + atún', '9:00 AM', false),
          _buildTask(context, 'Revisar peso', '6:00 PM', false),
        ],
      ),
    );
  }

  Widget _buildTask(BuildContext context, String title, String time, bool completed) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppStyles.paddingS),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {
            // Por ahora solo muestra un mensaje
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Tarea: $title'),
                duration: const Duration(seconds: 1),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(AppStyles.paddingM),
            decoration: BoxDecoration(
              color: AppColors.glassBackground,
              borderRadius: AppStyles.borderRadiusM,
              border: Border.all(
                color: AppColors.glassBorder,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: completed
                        ? AppColors.primary
                        : AppColors.glassBackground,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                  child: completed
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
                    title,
                    style: TextStyle(
                      fontSize: AppStyles.textBodySmall,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: AppStyles.textLabelMedium,
                    color: AppColors.accent,
                    fontWeight: AppStyles.weightMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveCalendarsCard(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.push(AppRouter.calendar),
        child: GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Calendarios activos',
                style: TextStyle(
                  fontSize: AppStyles.textSubtitleMedium,
                  fontWeight: AppStyles.weightSemiBold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppStyles.paddingM),
              _buildCalendarItem(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarItem() {
    return Container(
      padding: const EdgeInsets.all(AppStyles.paddingM),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.primary.withOpacity(0.05),
          ],
        ),
        borderRadius: AppStyles.borderRadiusL,
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Icono
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: AppStyles.borderRadiusM,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                '🐓',
                style: TextStyle(fontSize: 24),
              ),
            ),
          ),
          const SizedBox(width: AppStyles.paddingM),
          
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Gallo Rojo',
                  style: TextStyle(
                    fontSize: AppStyles.textBodyMedium,
                    fontWeight: AppStyles.weightSemiBold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Día 8/21 • Pelea: 15 Nov',
                  style: TextStyle(
                    fontSize: AppStyles.textLabelLarge,
                    color: AppColors.textQuaternary,
                  ),
                ),
                const SizedBox(height: AppStyles.paddingS),
                
                // Progress bar
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.glassBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: 0.38,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: AppColors.progressGradient,
                        borderRadius: BorderRadius.circular(2),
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConsultAIButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppStyles.paddingM),
      child: PrimaryButton(
        text: 'Consultar IA',
        icon: Icons.chat_bubble_rounded,
        onPressed: () => context.push(AppRouter.chat),
      ),
    );
  }
}