import 'package:whisker_interview/core/models/failure.dart';
import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/shared/data/mock/mock_data.dart';
import 'package:whisker_interview/features/shared/data/models/vet_visit.codegen.dart';
import 'package:whisker_interview/features/shared/data/repositories/vet_visit_repository.dart';

class MockVetVisitRepository implements VetVisitRepository {
  @override
  Future<Result<List<VetVisit>>> getVisitsByPet(String petId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final visits =
        MockData.allVisits.where((v) => v.petId == petId).toList();
    return Result.data(visits);
  }

  @override
  Future<Result<VetVisit>> getVisitById(String visitId) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    try {
      final visit = MockData.allVisits.firstWhere((v) => v.id == visitId);
      return Result.data(visit);
    } catch (_) {
      return const Result.failure(
        ServerFailure(message: 'Visit not found', statusCode: 404),
      );
    }
  }

  @override
  Future<Result<List<VetVisit>>> getVisitsByCustomer(
    String customerId,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final visits = MockData.allVisits
        .where((v) => v.customerId == customerId)
        .toList();
    return Result.data(visits);
  }
}
