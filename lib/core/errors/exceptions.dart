/// Custom exceptions for StayAI
class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException({required this.message, this.statusCode});

  @override
  String toString() => 'AppException: $message (status: $statusCode)';
}

class NetworkException extends AppException {
  const NetworkException({super.message = 'No internet connection', super.statusCode});
}

class ServerException extends AppException {
  const ServerException({required super.message, super.statusCode});
}

class AuthException extends AppException {
  const AuthException({required super.message, super.statusCode});
}

class CacheException extends AppException {
  const CacheException({required super.message, super.statusCode});
}

class ValidationException extends AppException {
  const ValidationException({required super.message, super.statusCode});
}

class PermissionException extends AppException {
  const PermissionException({required super.message, super.statusCode});
}

class NotFoundException extends AppException {
  const NotFoundException({required super.message, super.statusCode = 404});
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({super.message = 'Unauthorized', super.statusCode = 401});
}
