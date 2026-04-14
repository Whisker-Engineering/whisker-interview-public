import 'package:json_annotation/json_annotation.dart';

enum UserRole {
  @JsonValue('customer')
  customer,
  @JsonValue('vet')
  vet;

  String get displayName => switch (this) {
        UserRole.customer => 'Customer',
        UserRole.vet => 'Veterinarian',
      };
}
