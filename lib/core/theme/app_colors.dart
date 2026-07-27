import 'package:flutter/material.dart';

/// Centralized color palette for the portfolio.
/// Dark theme is the primary brand experience; light theme mirrors
/// the same accent hues on a brightened surface set.
class AppColors {
  AppColors._();

  // Brand accent — used across both themes
  static const Color primary = Color(0xFF6C63FF); // indigo/violet
  static const Color secondary = Color(0xFF00D9C0); // teal accent
  static const Color tertiary = Color(0xFFFF6B9D); // magenta accent (sparingly)

  // Dark theme surfaces
  static const Color darkBackground = Color(0xFF0A0A0F);
  static const Color darkSurface = Color(0xFF13131C);
  static const Color darkSurfaceElevated = Color(0xFF1B1B27);
  static const Color darkGlass = Color(0x1AFFFFFF);
  static const Color darkBorder = Color(0x1FFFFFFF);
  static const Color darkTextPrimary = Color(0xFFF5F5FA);
  static const Color darkTextSecondary = Color(0xFFA0A0B8);
  static const Color darkTextMuted = Color(0xFF6C6C82);

  // Light theme surfaces
  static const Color lightBackground = Color(0xFFF7F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFFFFFFF);
  static const Color lightGlass = Color(0x99FFFFFF);
  static const Color lightBorder = Color(0x1A000000);
  static const Color lightTextPrimary = Color(0xFF15151F);
  static const Color lightTextSecondary = Color(0xFF55556B);
  static const Color lightTextMuted = Color(0xFF8A8AA0);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static const LinearGradient heroGlow = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x336C63FF), Color(0x0000D9C0)],
  );

  static Color glassFill(Brightness brightness) =>
      brightness == Brightness.dark ? darkGlass : lightGlass;

  static Color borderColor(Brightness brightness) =>
      brightness == Brightness.dark ? darkBorder : lightBorder;

  static Color textPrimary(Brightness brightness) =>
      brightness == Brightness.dark ? darkTextPrimary : lightTextPrimary;

  static Color textSecondary(Brightness brightness) =>
      brightness == Brightness.dark ? darkTextSecondary : lightTextSecondary;

  static Color textMuted(Brightness brightness) =>
      brightness == Brightness.dark ? darkTextMuted : lightTextMuted;

  static Color surface(Brightness brightness) =>
      brightness == Brightness.dark ? darkSurface : lightSurface;

  static Color surfaceElevated(Brightness brightness) => brightness == Brightness.dark
      ? darkSurfaceElevated
      : lightSurfaceElevated;

  static Color background(Brightness brightness) =>
      brightness == Brightness.dark ? darkBackground : lightBackground;
}
