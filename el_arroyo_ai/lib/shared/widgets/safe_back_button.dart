import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';

/// Botón de atrás personalizado que maneja correctamente
/// la navegación cuando no hay historial previo
class SafeBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? homeRoute;

  const SafeBackButton({
    Key? key,
    this.onPressed,
    this.homeRoute = '/',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back, color: AppColors.primary),
      onPressed: () {
        if (onPressed != null) {
          onPressed!();
        } else {
          _handleBackNavigation(context);
        }
      },
    );
  }

  void _handleBackNavigation(BuildContext context) {
    // Verificar si podemos hacer pop
    if (context.canPop()) {
      context.pop();
    } else {
      // Si no hay historial, ir al home
      context.go(homeRoute!);
    }
  }
}