import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/shared/data/models/customer.codegen.dart';

abstract class CustomerRepository {
  Future<Result<List<Customer>>> getCustomers();
  Future<Result<Customer>> getCustomerById(String customerId);
}
