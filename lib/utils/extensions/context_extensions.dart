import 'package:flutter/material.dart';
import 'package:whisker_interview/theme/vet_records_color_scheme.dart';
import 'package:whisker_interview/theme/vet_records_text_theme.dart';

extension ThemeExtensions on BuildContext {
  VetRecordsColorScheme get colors =>
      Theme.of(this).extension<VetRecordsColorScheme>()!;

  VetRecordsTextTheme get textStyles =>
      Theme.of(this).extension<VetRecordsTextTheme>()!;
}
