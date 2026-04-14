sealed class Failure {
  const Failure({required this.message, this.stackTrace});

  final String message;
  final StackTrace? stackTrace;

  @override
  String toString() => 'Failure: $message';
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.stackTrace, this.statusCode});

  final int? statusCode;
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.stackTrace});
}

class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.stackTrace});
}
