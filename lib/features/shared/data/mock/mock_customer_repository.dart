import 'package:whisker_interview/core/models/failure.dart';
import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/shared/data/mock/mock_data.dart';
import 'package:whisker_interview/features/shared/data/models/customer.codegen.dart';
import 'package:whisker_interview/features/shared/data/repositories/customer_repository.dart';

class MockCustomerRepository implements CustomerRepository {
  @override
  Future<Result<List<Customer>>> getCustomers() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return Result.data(MockData.customers);
  }

  @override
  Future<Result<Customer>> getCustomerById(String customerId) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    try {
      final customer =
          MockData.customers.firstWhere((c) => c.id == customerId);
      return Result.data(customer);
    } catch (_) {
      return const Result.failure(
        ServerFailure(message: 'Customer not found', statusCode: 404),
      );
    }
  }
}
