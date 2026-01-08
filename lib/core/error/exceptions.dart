/// Server Exception
class ServerException implements Exception {
  final String message;

  ServerException(this.message);
}

/// Cache Exception
class CacheException implements Exception {
  final String message;

  CacheException(this.message);
}

/// Network Exception
class NetworkException implements Exception {
  final String message;

  NetworkException(this.message);
}
