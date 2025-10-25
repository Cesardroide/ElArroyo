import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import '../constants/app_styles.dart';

/// Tema principal de El Arroyo AI
class AppTheme {
  AppTheme._();

  /// Tema oscuro (el único que usaremos)
  static ThemeData get darkTheme {
    return ThemeData(
      // ============================================================
      // MODO OSCURO
      // ============================================================
      brightness: Brightness.dark,
      useMaterial3: true,

      // ============================================================
      // ESQUEMA DE COLORES
      // ============================================================
      colorScheme: ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.background,
        background: AppColors.backgroundDark,
        error: AppColors.error,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.textPrimary,
        onBackground: AppColors.textPrimary,
        onError: Colors.white,
      ),

      // ============================================================
      // COLORES DE FONDO
      // ============================================================
      scaffoldBackgroundColor: AppColors.backgroundDark,
      canvasColor: AppColors.background,

      // ============================================================
      // TIPOGRAFÍA
      // ============================================================
      fontFamily: '-apple-system, BlinkMacSystemFont, Segoe UI, Roboto',
      
      textTheme: TextTheme(
        // Títulos
        displayLarge: TextStyle(
          fontSize: AppStyles.textTitleLarge,
          fontWeight: AppStyles.weightBold,
          color: AppColors.textPrimary,
        ),
        displayMedium: TextStyle(
          fontSize: AppStyles.textTitleMedium,
          fontWeight: AppStyles.weightBold,
          color: AppColors.textPrimary,
        ),
        displaySmall: TextStyle(
          fontSize: AppStyles.textTitleSmall,
          fontWeight: AppStyles.weightSemiBold,
          color: AppColors.textPrimary,
        ),
        
        // Subtítulos
        headlineLarge: TextStyle(
          fontSize: AppStyles.textSubtitleLarge,
          fontWeight: AppStyles.weightSemiBold,
          color: AppColors.textPrimary,
        ),
        headlineMedium: TextStyle(
          fontSize: AppStyles.textSubtitleMedium,
          fontWeight: AppStyles.weightSemiBold,
          color: AppColors.textPrimary,
        ),
        headlineSmall: TextStyle(
          fontSize: AppStyles.textSubtitleSmall,
          fontWeight: AppStyles.weightSemiBold,
          color: AppColors.textPrimary,
        ),
        
        // Cuerpo
        bodyLarge: TextStyle(
          fontSize: AppStyles.textBodyLarge,
          fontWeight: AppStyles.weightRegular,
          color: AppColors.textSecondary,
        ),
        bodyMedium: TextStyle(
          fontSize: AppStyles.textBodyMedium,
          fontWeight: AppStyles.weightRegular,
          color: AppColors.textSecondary,
        ),
        bodySmall: TextStyle(
          fontSize: AppStyles.textBodySmall,
          fontWeight: AppStyles.weightRegular,
          color: AppColors.textTertiary,
        ),
        
        // Labels
        labelLarge: TextStyle(
          fontSize: AppStyles.textLabelLarge,
          fontWeight: AppStyles.weightMedium,
          color: AppColors.textTertiary,
        ),
        labelMedium: TextStyle(
          fontSize: AppStyles.textLabelMedium,
          fontWeight: AppStyles.weightMedium,
          color: AppColors.textTertiary,
        ),
        labelSmall: TextStyle(
          fontSize: AppStyles.textLabelSmall,
          fontWeight: AppStyles.weightMedium,
          color: AppColors.textQuaternary,
        ),
      ),

      // ============================================================
      // APP BAR
      // ============================================================
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: TextStyle(
          fontSize: AppStyles.textTitleSmall,
          fontWeight: AppStyles.weightSemiBold,
          color: AppColors.textPrimary,
        ),
        iconTheme: IconThemeData(
          color: AppColors.primary,
          size: AppStyles.iconL,
        ),
      ),

      // ============================================================
      // BOTONES
      // ============================================================
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: AppStyles.paddingL,
            vertical: AppStyles.paddingM,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppStyles.borderRadiusL,
          ),
          textStyle: TextStyle(
            fontSize: AppStyles.textBodyMedium,
            fontWeight: AppStyles.weightSemiBold,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: AppStyles.paddingM,
            vertical: AppStyles.paddingS,
          ),
          textStyle: TextStyle(
            fontSize: AppStyles.textBodyMedium,
            fontWeight: AppStyles.weightMedium,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(
            color: AppColors.primary.withOpacity(0.3),
            width: 1,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppStyles.paddingL,
            vertical: AppStyles.paddingM,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppStyles.borderRadiusL,
          ),
          textStyle: TextStyle(
            fontSize: AppStyles.textBodyMedium,
            fontWeight: AppStyles.weightSemiBold,
          ),
        ),
      ),

      // ============================================================
      // INPUT FIELDS
      // ============================================================
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.glassBackground,
        border: OutlineInputBorder(
          borderRadius: AppStyles.borderRadiusL,
          borderSide: BorderSide(
            color: AppColors.glassBorder,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppStyles.borderRadiusL,
          borderSide: BorderSide(
            color: AppColors.glassBorder,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppStyles.borderRadiusL,
          borderSide: BorderSide(
            color: AppColors.primary.withOpacity(0.5),
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppStyles.borderRadiusL,
          borderSide: BorderSide(
            color: AppColors.error.withOpacity(0.5),
            width: 1,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppStyles.paddingL,
          vertical: AppStyles.paddingM,
        ),
        hintStyle: TextStyle(
          color: AppColors.textPlaceholder,
          fontSize: AppStyles.textBodyMedium,
        ),
      ),

      // ============================================================
      // CARDS
      // ============================================================
      cardTheme: CardThemeData(
        color: AppColors.glassBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppStyles.borderRadiusXL,
          side: BorderSide(
            color: AppColors.glassBorder,
            width: 1,
          ),
        ),
        margin: EdgeInsets.symmetric(
          vertical: AppStyles.marginS,
        ),
      ),

      // ============================================================
      // DIVIDERS
      // ============================================================
      dividerTheme: DividerThemeData(
        color: AppColors.glassBorder,
        thickness: 1,
        space: AppStyles.paddingM,
      ),

      // ============================================================
      // CHECKBOXES
      // ============================================================
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppColors.primary;
          }
          return Colors.transparent;
        }),
        side: BorderSide(
          color: AppColors.primary,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),

      // ============================================================
      // SWITCHES
      // ============================================================
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.all(Colors.white),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppColors.primary;
          }
          return AppColors.glassBorder;
        }),
      ),

      // ============================================================
      // FLOATING ACTION BUTTON
      // ============================================================
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 8,
        shape: CircleBorder(),
      ),

      // ============================================================
      // BOTTOM NAVIGATION BAR
      // ============================================================
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.glassBackground,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textQuaternary,
        selectedLabelStyle: TextStyle(
          fontSize: AppStyles.textLabelMedium,
          fontWeight: AppStyles.weightMedium,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: AppStyles.textLabelMedium,
          fontWeight: AppStyles.weightRegular,
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // ============================================================
      // DIALOGS
      // ============================================================
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: AppStyles.borderRadiusXL,
          side: BorderSide(
            color: AppColors.glassBorder,
            width: 1,
          ),
        ),
        elevation: 8,
      ),

      // ============================================================
      // SNACKBAR
      // ============================================================
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.background,
        contentTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: AppStyles.textBodyMedium,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppStyles.borderRadiusL,
        ),
      ),

      // ============================================================
      // PROGRESS INDICATOR
      // ============================================================
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.glassBorder,
      ),
    );
  }

  /// Configuración de la barra de estado del sistema
  static void setSystemUIOverlay() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  }
}
