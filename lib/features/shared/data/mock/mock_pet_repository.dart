import 'package:whisker_interview/core/models/failure.dart';
import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/shared/data/mock/mock_data.dart';
import 'package:whisker_interview/features/shared/data/models/pet.codegen.dart';
import 'package:whisker_interview/features/shared/data/repositories/pet_repository.dart';

class MockPetRepository implements PetRepository {
  @override
  Future<Result<List<Pet>>> getPetsByCustomer(String customerId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final pets =
        MockData.allPets.where((p) => p.customerId == customerId).toList();
    return Result.data(pets);
  }

  @override
  Future<Result<Pet>> getPetById(String petId) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    try {
      final pet = MockData.allPets.firstWhere((p) => p.id == petId);
      return Result.data(pet);
    } catch (_) {
      return const Result.failure(
        ServerFailure(message: 'Pet not found', statusCode: 404),
      );
    }
  }

  @override
  Future<Result<List<Pet>>> getAllPets() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return Result.data(MockData.allPets);
  }
}
