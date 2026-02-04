import 'package:flutter/material.dart';

/// App-wide constants
class AppConstants {
  // App Info
  static const String appName = 'VoltGrid Pro';
  static const String version = '1.0.0';

  // Support Types
  static const List<String> supportTypes = [
    'PH-11/500 daN',
    'PH-12/500 daN',
    'PH-13/500 daN',
    'PH-14/500 daN',
    'PH-15/500 daN',
  ];

  // Function Types
  static const List<String> functionTypes = [
    'FL - Fin de Linea',
    'A - Alineación',
    'AD - Ángulo Desviación',
    'R - Retención',
    'AR - Anclaje Retención',
  ];

  // Voltage Levels
  static const List<String> voltageLevels = [
    'MT-34.5 kV',
    'MT-13.2 kV',
    'BT',
  ];

  // Configuration Types
  static const List<String> configurationTypes = [
    'Horizontal',
    'Vertical',
    'Triangular',
  ];

  // Transformation Options
  static const List<String> transformationOptions = [
    'No',
    'Sí',
  ];

  // Level Options
  static const List<String> levelOptions = [
    'MT-13.2 kV',
    'MT-34.5 kV',
    'BT',
  ];

  // Colors
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color cardBackground = Color(0xFF1E293B);
  static const Color sidebarBackground = Color(0xFFF8FAFC);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color borderColor = Color(0xFFE2E8F0);

  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double borderRadius = 8.0;
}
