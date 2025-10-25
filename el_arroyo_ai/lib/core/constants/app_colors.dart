import 'package:flutter/material.dart';

/// Colores de El Arroyo AI
/// Basado en la paleta Glassmorphism + Vibrante y Tech
class AppColors {
  AppColors._(); // Constructor privado para prevenir instanciación

  // ============================================================
  // COLORES PRINCIPALES
  // ============================================================
  
  /// Azul Brillante - Color principal de la app
  static const Color primary = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF2563EB);
  
  /// Fondo - Azul Oscuro
  static const Color background = Color(0xFF1E293B);
  static const Color backgroundDark = Color(0xFF0F172A);
  
  /// Acento - Naranja
  static const Color accent = Color(0xFFF97316);
  static const Color accentDark = Color(0xFFEA580C);
  
  /// Secundario - Gris Claro
  static const Color secondary = Color(0xFF94A3B8);
  static const Color secondaryDark = Color(0xFF64748B);

  // ============================================================
  // COLORES DE ESTADO
  // ============================================================
  
  /// Éxito - Verde
  static const Color success = Color(0xFF10B981);
  static const Color successDark = Color(0xFF059669);
  
  /// Advertencia - Amarillo
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningDark = Color(0xFFD97706);
  
  /// Error/Peligro - Rojo
  static const Color error = Color(0xFFEF4444);
  static const Color errorDark = Color(0xFFDC2626);
  
  /// Info - Morado
  static const Color info = Color(0xFF8B5CF6);
  static const Color infoDark = Color(0xFF7C3AED);

  // ============================================================
  // COLORES DE TEXTO
  // ============================================================
  
  /// Texto principal
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xE6FFFFFF); // 90% opacity
  static const Color textTertiary = Color(0xB3FFFFFF); // 70% opacity
  static const Color textQuaternary = Color(0x80FFFFFF); // 50% opacity
  static const Color textDisabled = Color(0x66FFFFFF); // 40% opacity
  static const Color textPlaceholder = Color(0x4DFFFFFF); // 30% opacity

  // ============================================================
  // COLORES GLASSMORPHISM
  // ============================================================
  
  /// Fondo de cards con efecto vidrio
  static const Color glassBackground = Color(0x0DFFFFFF); // 5% opacity
  static const Color glassBorder = Color(0x1AFFFFFF); // 10% opacity
  static const Color glassHover = Color(0x1AFFFFFF); // 10% opacity
  
  /// Overlay para modales
  static const Color overlay = Color(0x80000000); // 50% black

  // ============================================================
  // GRADIENTES
  // ============================================================
  
  /// Gradiente de fondo principal
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [background, backgroundDark],
  );
  
  /// Gradiente azul (botones principales)
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );
  
  /// Gradiente naranja (acentos)
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, accentDark],
  );
  
  /// Gradiente verde (éxito)
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [success, successDark],
  );
  
  /// Gradiente rojo (error)
  static const LinearGradient errorGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [error, errorDark],
  );
  
  /// Gradiente para progress bars
  static const LinearGradient progressGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primary, accent],
  );

  // ============================================================
  // COLORES POR ESTADO (Stock, Tareas, etc.)
  // ============================================================
  
  /// Stock alto (> 60%)
  static const Color stockHigh = success;
  static const LinearGradient stockHighGradient = successGradient;
  
  /// Stock medio (30-60%)
  static const Color stockMedium = accent;
  static const LinearGradient stockMediumGradient = accentGradient;
  
  /// Stock bajo (< 30%)
  static const Color stockLow = error;
  static const LinearGradient stockLowGradient = errorGradient;

  // ============================================================
  // COLORES DE NAVEGACIÓN
  // ============================================================
  
  /// Item de navegación activo
  static const Color navActive = primary;
  static const Color navActiveBackground = Color(0x1A3B82F6); // 10% opacity
  
  /// Item de navegación inactivo
  static const Color navInactive = Color(0x80FFFFFF); // 50% opacity
  static const Color navInactiveBackground = Colors.transparent;

  // ============================================================
  // SOMBRAS
  // ============================================================
  
  /// Sombras estándar para cards
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.3),
      blurRadius: 32,
      offset: const Offset(0, 8),
    ),
  ];
  
  /// Sombras para botones
  static List<BoxShadow> get buttonShadow => [
    BoxShadow(
      color: primary.withOpacity(0.4),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
  
  /// Sombras con glow azul
  static List<BoxShadow> get primaryGlow => [
    BoxShadow(
      color: primary.withOpacity(0.3),
      blurRadius: 30,
      spreadRadius: 0,
    ),
  ];
  
  /// Sombras con glow naranja
  static List<BoxShadow> get accentGlow => [
    BoxShadow(
      color: accent.withOpacity(0.3),
      blurRadius: 30,
      spreadRadius: 0,
    ),
  ];

  // ============================================================
  // HELPERS
  // ============================================================
  
  /// Obtiene el color apropiado según el porcentaje de stock
  static Color getStockColor(double percentage) {
    if (percentage < 30) return stockLow;
    if (percentage < 60) return stockMedium;
    return stockHigh;
  }
  
  /// Obtiene el gradiente apropiado según el porcentaje de stock
  static LinearGradient getStockGradient(double percentage) {
    if (percentage < 30) return stockLowGradient;
    if (percentage < 60) return stockMediumGradient;
    return stockHighGradient;
  }
  
  /// Obtiene el color con opacidad
  static Color withAlpha(Color color, double opacity) {
    assert(opacity >= 0.0 && opacity <= 1.0);
    return color.withOpacity(opacity);
  }
}
