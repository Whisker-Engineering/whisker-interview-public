import 'package:flutter/material.dart';
import 'package:whisker_interview/theme/vet_records_color_scheme.dart';

class VetRecordsTextTheme extends ThemeExtension<VetRecordsTextTheme> {
  const VetRecordsTextTheme({
    required this.title,
    required this.header1,
    required this.header2,
    required this.header3,
    required this.subheader1,
    required this.subheader2,
    required this.body1,
    required this.body2,
    required this.caption,
  });

  factory VetRecordsTextTheme.fromColorScheme(VetRecordsColorScheme colors) {
    return VetRecordsTextTheme(
      title: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: colors.text1,
      ),
      header1: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: colors.text1,
      ),
      header2: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: colors.text1,
      ),
      header3: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: colors.text1,
      ),
      subheader1: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: colors.text1,
      ),
      subheader2: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: colors.text2,
      ),
      body1: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: colors.text2,
      ),
      body2: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: colors.text3,
      ),
      caption: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: colors.text3,
      ),
    );
  }

  final TextStyle title;
  final TextStyle header1;
  final TextStyle header2;
  final TextStyle header3;
  final TextStyle subheader1;
  final TextStyle subheader2;
  final TextStyle body1;
  final TextStyle body2;
  final TextStyle caption;

  @override
  VetRecordsTextTheme copyWith({
    TextStyle? title,
    TextStyle? header1,
    TextStyle? header2,
    TextStyle? header3,
    TextStyle? subheader1,
    TextStyle? subheader2,
    TextStyle? body1,
    TextStyle? body2,
    TextStyle? caption,
  }) {
    return VetRecordsTextTheme(
      title: title ?? this.title,
      header1: header1 ?? this.header1,
      header2: header2 ?? this.header2,
      header3: header3 ?? this.header3,
      subheader1: subheader1 ?? this.subheader1,
      subheader2: subheader2 ?? this.subheader2,
      body1: body1 ?? this.body1,
      body2: body2 ?? this.body2,
      caption: caption ?? this.caption,
    );
  }

  @override
  VetRecordsTextTheme lerp(VetRecordsTextTheme? other, double t) {
    if (other is! VetRecordsTextTheme) return this;
    return VetRecordsTextTheme(
      title: TextStyle.lerp(title, other.title, t)!,
      header1: TextStyle.lerp(header1, other.header1, t)!,
      header2: TextStyle.lerp(header2, other.header2, t)!,
      header3: TextStyle.lerp(header3, other.header3, t)!,
      subheader1: TextStyle.lerp(subheader1, other.subheader1, t)!,
      subheader2: TextStyle.lerp(subheader2, other.subheader2, t)!,
      body1: TextStyle.lerp(body1, other.body1, t)!,
      body2: TextStyle.lerp(body2, other.body2, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
    );
  }
}
