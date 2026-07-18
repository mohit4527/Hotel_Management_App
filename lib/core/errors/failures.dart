import 'package:equatable/equatable.dart';

/// Base failure class for clean architecture error handling
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

/// Network related failures
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'No internet connection', super.statusCode});
}

/// Server related failures
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode});
}

/// Authentication failures
class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.statusCode});
}

/// Cache/local storage failures
class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.statusCode});
}

/// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.statusCode});
}

/// Permission failures
class PermissionFailure extends Failure {
  const PermissionFailure({required super.message, super.statusCode});
}

/// Not found failures
class NotFoundFailure extends Failure {
  const NotFoundFailure({required super.message, super.statusCode = 404});
}

/// Unauthorized failures
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({super.message = 'Unauthorized access', super.statusCode = 401});
}

/// Unknown failures
class UnknownFailure extends Failure {
  const UnknownFailure({super.message = 'An unexpected error occurred', super.statusCode});
}
