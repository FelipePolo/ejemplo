/// Base class for all exceptions in the data layer
class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}

/// Exception when cache operations fail
class CacheException implements Exception {
  final String message;
  CacheException(this.message);
}

/// Exception when validation fails
class ValidationException implements Exception {
  final String message;
  ValidationException(this.message);
}
