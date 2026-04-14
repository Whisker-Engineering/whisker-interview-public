import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer.codegen.freezed.dart';
part 'customer.codegen.g.dart';

@freezed
abstract class Customer with _$Customer {
  const factory Customer({
    required String id,
    required String name,
    required String email,
    required List<String> petIds,
    DateTime? lastVisitDate,
    DateTime? birthday,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);
}
