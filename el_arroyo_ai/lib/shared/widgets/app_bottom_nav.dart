import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/router/app_router.dart';

/// Bottom Navigation Bar con glassmorphism (4 botones)
class AppBottomNav extends StatelessWidget {
  final String currentRoute;

  const AppBottomNav({
    Key? key,
    required this.currentRoute,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppStyles.radiusXXL),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: AppStyles.blurStandard,
            sigmaY: AppStyles.blurStandard,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(
              vertical: AppStyles.paddingM,
              horizontal: AppStyles.paddingS,
            ),
            decoration: BoxDecoration(
              color: AppColors.glassBackground,
              borderRadius: BorderRadius.circular(AppStyles.radiusXXL),
              border: Border.all(
                color: AppColors.glassBorder,
                width: 1,
              ),
              boxShadow: AppColors.cardShadow,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Inicio',
                  isActive: currentRoute == AppRouter.home,
                  onTap: () {
                    if (currentRoute != AppRouter.home) {
                      // Usa go para ir al home (reemplaza todo el stack)
                      context.go(AppRouter.home);
                    }
                  },
                ),
                _NavItem(
                  icon: Icons.chat_bubble_rounded,
                  label: 'Chat',
                  isActive: currentRoute == AppRouter.chat,
                  onTap: () {
                    if (currentRoute != AppRouter.chat) {
                      context.go(AppRouter.chat);
                    }
                  },
                ),
                _NavItem(
                  icon: Icons.calendar_today_rounded,
                  label: 'Calendario',
                  isActive: currentRoute == AppRouter.calendar,
                  onTap: () {
                    if (currentRoute != AppRouter.calendar) {
                      context.go(AppRouter.calendar);
                    }
                  },
                ),
                _NavItem(
                  icon: Icons.medical_services_rounded,
                  label: 'Inventario',
                  isActive: currentRoute == AppRouter.inventory,
                  onTap: () {
                    if (currentRoute != AppRouter.inventory) {
                      context.go(AppRouter.inventory);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Item individual de navegación
class _NavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  }) : super(key: key);

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: AppStyles.animationStandard,
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(
            horizontal: AppStyles.paddingM,
            vertical: AppStyles.paddingS,
          ),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppColors.navActiveBackground
                : _isHovered
                    ? AppColors.glassHover
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(AppStyles.radiusL),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: AppStyles.iconL,
                color: widget.isActive
                    ? AppColors.navActive
                    : AppColors.navInactive,
              ),
              const SizedBox(height: 4),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: AppStyles.textLabelMedium,
                  fontWeight: widget.isActive
                      ? AppStyles.weightMedium
                      : AppStyles.weightRegular,
                  color: widget.isActive
                      ? AppColors.navActive
                      : AppColors.navInactive,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}