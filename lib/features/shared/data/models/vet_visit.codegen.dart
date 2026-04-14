import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:whisker_interview/features/shared/data/models/document_model.codegen.dart';
import 'package:whisker_interview/features/shared/data/models/vaccination.codegen.dart';

part 'vet_visit.codegen.freezed.dart';
part 'vet_visit.codegen.g.dart';

@freezed
abstract class VetVisit with _$VetVisit {
  const factory VetVisit({
    required String id,
    required String petId,
    required String customerId,
    required String title,
    required DateTime date,
    int? heartRate,
    double? weight,
    List<Vaccination>? vaccinations,
    List<DocumentModel>? documents,
    BillStatus? billStatus,
  }) = _VetVisit;

  factory VetVisit.fromJson(Map<String, dynamic> json) =>
      _$VetVisitFromJson(json);
}

enum BillStatus {
  @JsonValue('PAID')
  paid,
  @JsonValue('UNPAID')
  unpaid,
  @JsonValue('PENDING')
  pending;

  String get displayName => switch (this) {
        BillStatus.paid => 'Paid',
        BillStatus.unpaid => 'Unpaid',
        BillStatus.pending => 'Pending',
      };
}
