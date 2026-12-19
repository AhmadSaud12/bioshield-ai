import 'package:flutter/material.dart';
import 'dart:ui';

class AppColors {
  static const primary = Color(0xFF2E7D32);
  static const primaryDark = Color(0xFF1B5E20);
  static const secondary = Color(0xFF1976D2);
  static const alert = Color(0xFFD32F2F);
  static const warning = Color(0xFFF57C00);
  static const success = Color(0xFF43A047);
  static const background = Color(0xFFFAFAFA);
  static const surface = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF212121);
  static const textSecondary = Color(0xFF757575);
  static const textPlaceholder = Color(0xFFBDBDBD);
  static const syncSaved = Color(0xFF388E3C);
  static const syncSyncing = Color(0xFFF57C00);
  static const synced = Color(0xFF2E7D32);

  static const vet = Color(0xFF1976D2);
  static const manager = Color(0xFF7B1FA2);
  static const worker = Color(0xFF2E7D32);

  static const paleGreen = Color(0xFFE8F5E9);
  static const paleBlue = Color(0xFFE3F2FD);
  static const palePurple = Color(0xFFF3E5F5);
  static const paleRed = Color(0xFFFDECEA);
  static const paleOrange = Color(0xFFFFF3E0);

  static const deepNavy = Color(0xFF0A192F);
  static const oceanBlue = Color(0xFF1565C0);
  static const spaceMatter = Color(0xFF1A237E);
  static const auroraGreen = Color(0xFF00E676);
  static const auroraBlue = Color(0xFF2979FF);
  static const auroraPurple = Color(0xFF651FFF);
  static const glassWhite = Color(0x20FFFFFF);
  static const glassBorder = Color(0x30FFFFFF);
  static const shadowSoft = Color(0x0D000000);
  static const shadowMedium = Color(0x1A000000);
}

class RoleColors {
  static Color getPrimary(String role) {
    switch (role) {
      case 'vet':
        return AppColors.vet;
      case 'manager':
        return AppColors.manager;
      case 'worker':
      default:
        return AppColors.worker;
    }
  }

  static Color getDark(String role) {
    switch (role) {
      case 'vet':
        return const Color(0xFF0D47A1);
      case 'manager':
        return const Color(0xFF4A148C);
      case 'worker':
      default:
        return AppColors.primaryDark;
    }
  }

  static Color getPale(String role) {
    switch (role) {
      case 'vet':
        return AppColors.paleBlue;
      case 'manager':
        return AppColors.palePurple;
      case 'worker':
      default:
        return AppColors.paleGreen;
    }
  }
}

class AppGradients {
  static const splashPrimary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.primaryDark, AppColors.primary, AppColors.success],
    stops: [0.0, 0.5, 1.0],
  );

  static const aurora = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.auroraGreen, AppColors.primary, AppColors.auroraBlue],
    stops: [0.0, 0.5, 1.0],
  );

  static const workerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.worker, AppColors.success],
  );

  static const vetGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.vet, AppColors.oceanBlue],
  );

  static const managerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.manager, AppColors.spaceMatter],
  );

  static LinearGradient glassShimmer = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.white.withValues(alpha: 0.3), Colors.white.withValues(alpha: 0.05), Colors.white.withValues(alpha: 0.3)],
    stops: const [0.0, 0.5, 1.0],
  );
}

class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;
  static const huge = 80.0;
}

class AppRadius {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const full = 999.0;
}

class AppElevation {
  static const none = 0.0;
  static const sm = 2.0;
  static const md = 4.0;
  static const lg = 8.0;
  static const xl = 16.0;
  static const xxl = 24.0;
}

class AppShadows {
  static List<BoxShadow> soft = [
    BoxShadow(
      color: AppColors.shadowSoft,
      blurRadius: AppElevation.lg,
      offset: const Offset(0, AppElevation.sm),
    ),
  ];

  static List<BoxShadow> medium = [
    BoxShadow(
      color: AppColors.shadowMedium,
      blurRadius: AppElevation.xl,
      offset: const Offset(0, AppElevation.md),
    ),
  ];

  static List<BoxShadow> glow(Color color, {double opacity = 0.4}) {
    return [
      BoxShadow(
        color: color.withValues(alpha: opacity),
        blurRadius: AppElevation.xxl,
        offset: const Offset(0, AppElevation.sm),
      ),
    ];
  }
}

class AppTextStyles {
  static const displayLarge = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    letterSpacing: 2,
    height: 1.2,
  );

  static const displayMedium = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: 0.5,
    height: 1.3,
  );

  static const headlineMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.4,
  );

  static const titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.5,
  );

  static const bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.25,
    height: 1.6,
  );

  static const bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.4,
    height: 1.5,
  );

  static const labelMedium = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.4,
  );
}

class AppGlass {
  static Widget card({
    required Widget child,
    double blur = 12,
    double opacity = 0.15,
    BorderRadius radius = const BorderRadius.all(Radius.circular(AppRadius.lg)),
    List<BoxShadow>? shadow,
    EdgeInsetsGeometry padding = const EdgeInsets.all(AppSpacing.md),
    BorderSide? border,
  }) {
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.surface.withValues(alpha: opacity),
            borderRadius: radius,
            border: border != null ? Border.fromBorderSide(border) : null,
            boxShadow: shadow ?? AppShadows.soft,
          ),
          child: child,
        ),
      ),
    );
  }
}

class AppTheme {
  static ThemeData lightTheme(String role) {
    final primary = RoleColors.getPrimary(role);

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
        primary: primary,
        primaryContainer: primary.withValues(alpha: 0.1),
      ),
      scaffoldBackgroundColor: AppColors.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 6,
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        ),
      ),
    );
  }
}
