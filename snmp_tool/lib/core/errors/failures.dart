import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
abstract class Failure extends Equatable {
  final String message;
  final int? code;

  const Failure(this.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

/// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.code});
}

/// SNMP-specific failures
class SnmpFailure extends Failure {
  const SnmpFailure(super.message, {super.code});
}

/// Device discovery failures
class DiscoveryFailure extends Failure {
  const DiscoveryFailure(super.message, {super.code});
}

/// Authentication failures
class AuthenticationFailure extends Failure {
  const AuthenticationFailure(super.message, {super.code});
}

/// Timeout failures
class TimeoutFailure extends Failure {
  const TimeoutFailure(super.message, {super.code});
}

/// Cache/Storage failures
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

/// File operation failures
class FileFailure extends Failure {
  const FileFailure(super.message, {super.code});
}

/// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code});
}

/// Server/API failures
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code});
}

/// Unknown/Unexpected failures
class UnknownFailure extends Failure {
  const UnknownFailure(super.message, {super.code});
}
