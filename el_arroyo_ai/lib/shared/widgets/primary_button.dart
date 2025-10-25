import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';

/// Botón principal con gradiente (estilo glassmorphism)
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final double? width;
  final double? height;
  final LinearGradient? gradient;
  final bool isSecondary;

  const PrimaryButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.width,
    this.height,
    this.gradient,
    this.isSecondary = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final effectiveGradient = isSecondary
        ? null
        : (gradient ?? AppColors.primaryGradient);

    return Container(
      width: width,
      height: height ?? AppStyles.buttonHeightL,
      margin: const EdgeInsets.symmetric(vertical: AppStyles.marginS),
      decoration: BoxDecoration(
        gradient: effectiveGradient,
        borderRadius: AppStyles.borderRadiusL,
        border: isSecondary
            ? Border.all(
                color: AppColors.accent.withOpacity(0.4),
                width: 1,
              )
            : null,
        color: isSecondary
            ? AppColors.accent.withOpacity(0.2)
            : null,
        boxShadow: isSecondary
            ? null
            : [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
                const BoxShadow(
                  color: Colors.white10,
                  blurRadius: 0,
                  offset: Offset(0, 1),
                ),
              ],
      ),
      child: ClipRRect(
        borderRadius: AppStyles.borderRadiusL,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: isLoading ? null : onPressed,
              splashColor: Colors.white24,
              highlightColor: Colors.white12,
              borderRadius: AppStyles.borderRadiusL,
              child: Center(
                child: isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isSecondary
                                ? AppColors.accent
                                : Colors.white,
                          ),
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (icon != null) ...[
                            Icon(
                              icon,
                              size: AppStyles.iconM,
                              color: isSecondary
                                  ? AppColors.accent
                                  : Colors.white,
                            ),
                            const SizedBox(width: AppStyles.paddingS),
                          ],
                          Text(
                            text,
                            style: TextStyle(
                              color: isSecondary
                                  ? AppColors.accent
                                  : Colors.white,
                              fontSize: AppStyles.textBodyMedium,
                              fontWeight: AppStyles.weightSemiBold,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Botón FAB (Floating Action Button) con animación
class GlassFAB extends StatefulWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String? tooltip;
  final Color? backgroundColor;

  const GlassFAB({
    Key? key,
    required this.onPressed,
    this.icon = Icons.add,
    this.tooltip,
    this.backgroundColor,
  }) : super(key: key);

  @override
  State<GlassFAB> createState() => _GlassFABState();
}

class _GlassFABState extends State<GlassFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppStyles.animationStandard,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 0.25).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _controller.forward(),
      onExit: (_) => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Transform.rotate(
              angle: _rotationAnimation.value * 3.14159, // 90 grados
              child: child,
            ),
          );
        },
        child: Container(
          width: AppStyles.fabSize,
          height: AppStyles.fabSize,
          decoration: BoxDecoration(
            gradient: widget.backgroundColor != null
                ? null
                : AppColors.primaryGradient,
            color: widget.backgroundColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: (widget.backgroundColor ?? AppColors.primary)
                    .withOpacity(0.5),
                blurRadius: 25,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onPressed,
              customBorder: const CircleBorder(),
              splashColor: Colors.white24,
              highlightColor: Colors.white12,
              child: Center(
                child: Icon(
                  widget.icon,
                  size: 28,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Botón de icono pequeño (para acciones en cards)
class IconActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? backgroundColor;
  final double? size;

  const IconActionButton({
    Key? key,
    required this.icon,
    this.onPressed,
    this.color,
    this.backgroundColor,
    this.size,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final effectiveSize = size ?? AppStyles.iconButtonSize;

    return Container(
      width: effectiveSize,
      height: effectiveSize,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.glassBackground,
        borderRadius: BorderRadius.circular(AppStyles.radiusS),
        border: Border.all(
          color: AppColors.glassBorder,
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(AppStyles.radiusS),
          splashColor: AppColors.primary.withOpacity(0.1),
          highlightColor: AppColors.primary.withOpacity(0.05),
          child: Center(
            child: Icon(
              icon,
              size: 14,
              color: color ?? AppColors.textTertiary,
            ),
          ),
        ),
      ),
    );
  }
}
