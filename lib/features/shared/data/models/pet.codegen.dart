import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet.codegen.freezed.dart';
part 'pet.codegen.g.dart';

@freezed
abstract class Pet with _$Pet {
  const factory Pet({
    required String id,
    required String name,
    required String breed,
    required PetEnvironment environment,
    required PetGender gender,
    required DateTime birthday,
    required String customerId,
    DateTime? lastVisitDate,
    String? avatarUrl,
  }) = _Pet;

  factory Pet.fromJson(Map<String, dynamic> json) => _$PetFromJson(json);
}

enum PetEnvironment {
  @JsonValue('INDOOR')
  indoor,
  @JsonValue('OUTDOOR')
  outdoor;

  String get displayName => switch (this) {
        PetEnvironment.indoor => 'Indoor',
        PetEnvironment.outdoor => 'Outdoor',
      };
}

enum PetGender {
  @JsonValue('MALE')
  male,
  @JsonValue('FEMALE')
  female;

  String get displayName => switch (this) {
        PetGender.male => 'Male',
        PetGender.female => 'Female',
      };
}
