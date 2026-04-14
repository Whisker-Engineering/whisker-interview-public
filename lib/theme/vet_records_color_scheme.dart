import 'package:flutter/material.dart';

class VetRecordsColorScheme extends ThemeExtension<VetRecordsColorScheme> {
  const VetRecordsColorScheme({
    required this.surface1,
    required this.surface2,
    required this.surface3,
    required this.primary,
    required this.text1,
    required this.text2,
    required this.text3,
    required this.accent1,
    required this.stroke1,
    required this.stroke2,
    required this.success,
    required this.error,
  });

  factory VetRecordsColorScheme.light() {
    return const VetRecordsColorScheme(
      surface1: Color(0xFFF1F1F1),
      surface2: Color(0xFFFCFCFC),
      surface3: Color(0xFFFFFFFF),
      primary: Color(0xFF33A6F9),
      text1: Color(0xFF3A3A3A),
      text2: Color(0xFF5F5F5F),
      text3: Color(0xFFB4B4B4),
      accent1: Color(0xFF33A6F9),
      stroke1: Color(0xFFF1F1F1),
      stroke2: Color(0xFFD3D3D3),
      success: Color(0xFF80CDA7),
      error: Color(0xFFE24E51),
    );
  }

  final Color surface1;
  final Color surface2;
  final Color surface3;
  final Color primary;
  final Color text1;
  final Color text2;
  final Color text3;
  final Color accent1;
  final Color stroke1;
  final Color stroke2;
  final Color success;
  final Color error;

  @override
  VetRecordsColorScheme copyWith({
    Color? surface1,
    Color? surface2,
    Color? surface3,
    Color? primary,
    Color? text1,
    Color? text2,
    Color? text3,
    Color? accent1,
    Color? stroke1,
    Color? stroke2,
    Color? success,
    Color? error,
  }) {
    return VetRecordsColorScheme(
      surface1: surface1 ?? this.surface1,
      surface2: surface2 ?? this.surface2,
      surface3: surface3 ?? this.surface3,
      primary: primary ?? this.primary,
      text1: text1 ?? this.text1,
      text2: text2 ?? this.text2,
      text3: text3 ?? this.text3,
      accent1: accent1 ?? this.accent1,
      stroke1: stroke1 ?? this.stroke1,
      stroke2: stroke2 ?? this.stroke2,
      success: success ?? this.success,
      error: error ?? this.error,
    );
  }

  @override
  VetRecordsColorScheme lerp(VetRecordsColorScheme? other, double t) {
    if (other is! VetRecordsColorScheme) return this;
    return VetRecordsColorScheme(
      surface1: Color.lerp(surface1, other.surface1, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      surface3: Color.lerp(surface3, other.surface3, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      text1: Color.lerp(text1, other.text1, t)!,
      text2: Color.lerp(text2, other.text2, t)!,
      text3: Color.lerp(text3, other.text3, t)!,
      accent1: Color.lerp(accent1, other.accent1, t)!,
      stroke1: Color.lerp(stroke1, other.stroke1, t)!,
      stroke2: Color.lerp(stroke2, other.stroke2, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}
