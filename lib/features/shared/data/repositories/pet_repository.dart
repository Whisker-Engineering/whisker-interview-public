import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/shared/data/models/pet.codegen.dart';

abstract class PetRepository {
  Future<Result<List<Pet>>> getPetsByCustomer(String customerId);
  Future<Result<Pet>> getPetById(String petId);
  Future<Result<List<Pet>>> getAllPets();
}
