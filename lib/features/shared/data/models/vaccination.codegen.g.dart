// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vaccination.codegen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Vaccination _$VaccinationFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Vaccination', json, ($checkedConvert) {
      final val = _Vaccination(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        administered: $checkedConvert('administered', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$VaccinationToJson(_Vaccination instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'administered': instance.administered,
    };
