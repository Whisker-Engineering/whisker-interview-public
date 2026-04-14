// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet.codegen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pet _$PetFromJson(Map<String, dynamic> json) => $checkedCreate('_Pet', json, (
  $checkedConvert,
) {
  final val = _Pet(
    id: $checkedConvert('id', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    breed: $checkedConvert('breed', (v) => v as String),
    environment: $checkedConvert(
      'environment',
      (v) => $enumDecode(_$PetEnvironmentEnumMap, v),
    ),
    gender: $checkedConvert(
      'gender',
      (v) => $enumDecode(_$PetGenderEnumMap, v),
    ),
    birthday: $checkedConvert('birthday', (v) => DateTime.parse(v as String)),
    customerId: $checkedConvert('customerId', (v) => v as String),
    lastVisitDate: $checkedConvert(
      'lastVisitDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    avatarUrl: $checkedConvert('avatarUrl', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$PetToJson(_Pet instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'breed': instance.breed,
  'environment': _$PetEnvironmentEnumMap[instance.environment]!,
  'gender': _$PetGenderEnumMap[instance.gender]!,
  'birthday': instance.birthday.toIso8601String(),
  'customerId': instance.customerId,
  'lastVisitDate': instance.lastVisitDate?.toIso8601String(),
  'avatarUrl': instance.avatarUrl,
};

const _$PetEnvironmentEnumMap = {
  PetEnvironment.indoor: 'INDOOR',
  PetEnvironment.outdoor: 'OUTDOOR',
};

const _$PetGenderEnumMap = {PetGender.male: 'MALE', PetGender.female: 'FEMALE'};
