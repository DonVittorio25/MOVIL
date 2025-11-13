class ServerException implements Exception {
  final String message;
  ServerException([this.message = 'Error del servidor']);
}

class CacheException implements Exception {
  final String message;
  CacheException([this.message = 'Error de caché']);
}

class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = 'Sin conexión a internet']);
}

class UnauthorizedException implements Exception {
  final String message;
  UnauthorizedException([this.message = 'No autorizado']);
}

class ValidationException implements Exception {
  final String message;
  ValidationException([this.message = 'Error de validación']);
}