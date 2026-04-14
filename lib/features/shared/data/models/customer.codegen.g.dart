// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer.codegen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Customer _$CustomerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Customer', json, ($checkedConvert) {
      final val = _Customer(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        email: $checkedConvert('email', (v) => v as String),
        petIds: $checkedConvert(
          'petIds',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        lastVisitDate: $checkedConvert(
          'lastVisitDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        birthday: $checkedConvert(
          'birthday',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CustomerToJson(_Customer instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'petIds': instance.petIds,
  'lastVisitDate': instance.lastVisitDate?.toIso8601String(),
  'birthday': instance.birthday?.toIso8601String(),
};
