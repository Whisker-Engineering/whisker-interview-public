// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vet_visit.codegen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VetVisit _$VetVisitFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_VetVisit', json, ($checkedConvert) {
      final val = _VetVisit(
        id: $checkedConvert('id', (v) => v as String),
        petId: $checkedConvert('petId', (v) => v as String),
        customerId: $checkedConvert('customerId', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        date: $checkedConvert('date', (v) => DateTime.parse(v as String)),
        heartRate: $checkedConvert('heartRate', (v) => (v as num?)?.toInt()),
        weight: $checkedConvert('weight', (v) => (v as num?)?.toDouble()),
        vaccinations: $checkedConvert(
          'vaccinations',
          (v) => (v as List<dynamic>?)
              ?.map((e) => Vaccination.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        documents: $checkedConvert(
          'documents',
          (v) => (v as List<dynamic>?)
              ?.map((e) => DocumentModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        billStatus: $checkedConvert(
          'billStatus',
          (v) => $enumDecodeNullable(_$BillStatusEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$VetVisitToJson(_VetVisit instance) => <String, dynamic>{
  'id': instance.id,
  'petId': instance.petId,
  'customerId': instance.customerId,
  'title': instance.title,
  'date': instance.date.toIso8601String(),
  'heartRate': instance.heartRate,
  'weight': instance.weight,
  'vaccinations': instance.vaccinations,
  'documents': instance.documents,
  'billStatus': _$BillStatusEnumMap[instance.billStatus],
};

const _$BillStatusEnumMap = {
  BillStatus.paid: 'PAID',
  BillStatus.unpaid: 'UNPAID',
  BillStatus.pending: 'PENDING',
};
