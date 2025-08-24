import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/snmp_device.dart';
import '../entities/snmp_request.dart';

/// Repository interface for SNMP operations
abstract class SnmpRepository {
  /// Performs an SNMP GET operation
  Future<Either<Failure, SnmpResponse>> performGet({
    required String targetAddress,
    required List<String> oids,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  });

  /// Performs an SNMP SET operation
  Future<Either<Failure, SnmpResponse>> performSet({
    required String targetAddress,
    required Map<String, dynamic> oidValuePairs,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  });

  /// Performs an SNMP WALK operation
  Future<Either<Failure, SnmpResponse>> performWalk({
    required String targetAddress,
    required String startOid,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  });

  /// Performs an SNMP GET-NEXT operation
  Future<Either<Failure, SnmpResponse>> performGetNext({
    required String targetAddress,
    required List<String> oids,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  });

  /// Performs an SNMP GET-BULK operation
  Future<Either<Failure, SnmpResponse>> performGetBulk({
    required String targetAddress,
    required List<String> oids,
    int nonRepeaters = 0,
    int maxRepetitions = 10,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  });

  /// Tests connectivity to an SNMP device
  Future<Either<Failure, bool>> testConnection({
    required String targetAddress,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
  });

  /// Gets system information from an SNMP device
  Future<Either<Failure, SnmpDevice>> getSystemInfo({
    required String targetAddress,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
  });

  /// Gets interface information from an SNMP device
  Future<Either<Failure, List<NetworkInterface>>> getInterfaceInfo({
    required String targetAddress,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
  });

  /// Gets interface statistics/counters
  Future<Either<Failure, List<NetworkInterface>>> getInterfaceCounters({
    required String targetAddress,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
  });
}
