import 'package:freezed_annotation/freezed_annotation.dart';

part 'vaccination.codegen.freezed.dart';
part 'vaccination.codegen.g.dart';

@freezed
abstract class Vaccination with _$Vaccination {
  const factory Vaccination({
    required String id,
    required String name,
    required bool administered,
  }) = _Vaccination;

  factory Vaccination.fromJson(Map<String, dynamic> json) =>
      _$VaccinationFromJson(json);
}
