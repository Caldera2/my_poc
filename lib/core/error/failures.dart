abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

// Network & Server
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super('No internet connection. Please check your network.');
}

class TimeoutFailure extends Failure {
  const TimeoutFailure() : super('Request timed out. Please try again.');
}

// Auth
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure() : super('Session expired. Please log in again.');
}

// Cache / Local
class CacheFailure extends Failure {
  const CacheFailure() : super('Unable to load cached data.');
}

// General
class UnexpectedFailure extends Failure {
  const UnexpectedFailure() : super('An unexpected error occurred.');
}