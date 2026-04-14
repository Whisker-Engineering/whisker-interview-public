import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/shared/data/models/vet_visit.codegen.dart';

abstract class VetVisitRepository {
  Future<Result<List<VetVisit>>> getVisitsByPet(String petId);
  Future<Result<VetVisit>> getVisitById(String visitId);
  Future<Result<List<VetVisit>>> getVisitsByCustomer(String customerId);
}
