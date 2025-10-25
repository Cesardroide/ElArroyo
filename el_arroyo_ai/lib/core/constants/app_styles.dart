import 'package:flutter/material.dart';

/// Constantes de estilos de El Arroyo AI
class AppStyles {
  AppStyles._();

  // ============================================================
  // ESPACIADO
  // ============================================================
  
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 15.0;
  static const double paddingL = 20.0;
  static const double paddingXL = 30.0;
  
  static const double marginXS = 4.0;
  static const double marginS = 8.0;
  static const double marginM = 15.0;
  static const double marginL = 20.0;
  static const double marginXL = 30.0;

  // ============================================================
  // BORDER RADIUS
  // ============================================================
  
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 15.0;
  static const double radiusXL = 20.0;
  static const double radiusXXL = 25.0;
  static const double radiusCircular = 9999.0; // Para círculos perfectos
  
  /// BorderRadius predefinidos
  static BorderRadius get borderRadiusS => BorderRadius.circular(radiusS);
  static BorderRadius get borderRadiusM => BorderRadius.circular(radiusM);
  static BorderRadius get borderRadiusL => BorderRadius.circular(radiusL);
  static BorderRadius get borderRadiusXL => BorderRadius.circular(radiusXL);
  static BorderRadius get borderRadiusXXL => BorderRadius.circular(radiusXXL);

  // ============================================================
  // TAMAÑOS DE ICONOS
  // ============================================================
  
  static const double iconS = 16.0;
  static const double iconM = 20.0;
  static const double iconL = 24.0;
  static const double iconXL = 36.0;
  static const double iconXXL = 48.0;

  // ============================================================
  // TAMAÑOS DE BOTONES
  // ============================================================
  
  static const double buttonHeightS = 36.0;
  static const double buttonHeightM = 44.0;
  static const double buttonHeightL = 52.0;
  
  static const double fabSize = 60.0;
  static const double iconButtonSize = 40.0;

  // ============================================================
  // BLUR (para glassmorphism)
  // ============================================================
  
  static const double blurLight = 10.0;
  static const double blurStandard = 20.0;
  static const double blurHeavy = 30.0;

  // ============================================================
  // DURACIÓN DE ANIMACIONES
  // ============================================================
  
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationStandard = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // ============================================================
  // TAMAÑOS DE TEXTO
  // ============================================================
  
  // Títulos
  static const double textTitleLarge = 28.0;
  static const double textTitleMedium = 24.0;
  static const double textTitleSmall = 20.0;
  
  // Subtítulos
  static const double textSubtitleLarge = 18.0;
  static const double textSubtitleMedium = 16.0;
  static const double textSubtitleSmall = 14.0;
  
  // Cuerpo
  static const double textBodyLarge = 16.0;
  static const double textBodyMedium = 15.0;
  static const double textBodySmall = 14.0;
  
  // Labels
  static const double textLabelLarge = 13.0;
  static const double textLabelMedium = 12.0;
  static const double textLabelSmall = 11.0;

  // ============================================================
  // PESOS DE TEXTO
  // ============================================================
  
  static const FontWeight weightLight = FontWeight.w300;
  static const FontWeight weightRegular = FontWeight.w400;
  static const FontWeight weightMedium = FontWeight.w500;
  static const FontWeight weightSemiBold = FontWeight.w600;
  static const FontWeight weightBold = FontWeight.w700;
  static const FontWeight weightExtraBold = FontWeight.w800;

  // ============================================================
  // ELEVACIÓN (Material)
  // ============================================================
  
  static const double elevationLow = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationHigh = 8.0;

  // ============================================================
  // CONSTRAINTS
  // ============================================================
  
  /// Ancho máximo para contenido (en tablets/desktop)
  static const double maxContentWidth = 600.0;
  
  /// Altura mínima de elementos clickeables (accesibilidad)
  static const double minTouchTarget = 44.0;

  // ============================================================
  // OPACIDADES
  // ============================================================
  
  static const double opacityDisabled = 0.4;
  static const double opacityMedium = 0.6;
  static const double opacityHigh = 0.85;
  static const double opacityFull = 1.0;

  // ============================================================
  // GLASS EFFECT VALUES
  // ============================================================
  
  /// Opacidad de fondo para cards glass
  static const double glassBackgroundOpacity = 0.05;
  
  /// Opacidad de borde para cards glass
  static const double glassBorderOpacity = 0.1;
  
  /// Opacidad de inset highlight
  static const double glassInsetOpacity = 0.1;
}
