import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/snmp_device.dart';
import '../../domain/entities/snmp_request.dart';
import '../../domain/repositories/snmp_repository.dart';
import '../datasources/snmp_remote_datasource.dart';

/// Implementation of SNMP repository
class SnmpRepositoryImpl implements SnmpRepository {
  final SnmpRemoteDataSource remoteDataSource;

  SnmpRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, SnmpResponse>> performGet({
    required String targetAddress,
    required List<String> oids,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  }) async {
    try {
      final response = await remoteDataSource.performGet(
        targetAddress: targetAddress,
        oids: oids,
        port: port,
        community: community,
        timeout: timeout,
        retries: retries,
      );

      if (response.isSuccess) {
        return Right(response);
      } else {
        return Left(SnmpFailure(
          response.errorMessage ?? 'SNMP GET operation failed',
          code: response.errorCode,
        ));
      }
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SnmpResponse>> performSet({
    required String targetAddress,
    required Map<String, dynamic> oidValuePairs,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  }) async {
    try {
      final response = await remoteDataSource.performSet(
        targetAddress: targetAddress,
        oidValuePairs: oidValuePairs,
        port: port,
        community: community,
        timeout: timeout,
        retries: retries,
      );

      if (response.isSuccess) {
        return Right(response);
      } else {
        return Left(SnmpFailure(
          response.errorMessage ?? 'SNMP SET operation failed',
          code: response.errorCode,
        ));
      }
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SnmpResponse>> performWalk({
    required String targetAddress,
    required String startOid,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  }) async {
    try {
      final response = await remoteDataSource.performWalk(
        targetAddress: targetAddress,
        startOid: startOid,
        port: port,
        community: community,
        timeout: timeout,
        retries: retries,
      );

      if (response.isSuccess) {
        return Right(response);
      } else {
        return Left(SnmpFailure(
          response.errorMessage ?? 'SNMP WALK operation failed',
          code: response.errorCode,
        ));
      }
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SnmpResponse>> performGetNext({
    required String targetAddress,
    required List<String> oids,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  }) async {
    // For simplicity, using GET operation as mock
    return performGet(
      targetAddress: targetAddress,
      oids: oids,
      port: port,
      community: community,
      timeout: timeout,
      retries: retries,
    );
  }

  @override
  Future<Either<Failure, SnmpResponse>> performGetBulk({
    required String targetAddress,
    required List<String> oids,
    int nonRepeaters = 0,
    int maxRepetitions = 10,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
    int retries = 3,
  }) async {
    // For simplicity, using GET operation as mock
    return performGet(
      targetAddress: targetAddress,
      oids: oids,
      port: port,
      community: community,
      timeout: timeout,
      retries: retries,
    );
  }

  @override
  Future<Either<Failure, bool>> testConnection({
    required String targetAddress,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
  }) async {
    try {
      final result = await remoteDataSource.testConnection(
        targetAddress: targetAddress,
        port: port,
        community: community,
        timeout: timeout,
      );
      return Right(result);
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SnmpDevice>> getSystemInfo({
    required String targetAddress,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
  }) async {
    try {
      final device = await remoteDataSource.getSystemInfo(
        targetAddress: targetAddress,
        port: port,
        community: community,
        timeout: timeout,
      );
      return Right(device);
    } catch (e) {
      return Left(SnmpFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<NetworkInterface>>> getInterfaceInfo({
    required String targetAddress,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
  }) async {
    try {
      // Mock interface data
      final interfaces = [
        NetworkInterface(
          index: 1,
          name: 'lo',
          description: 'Loopback Interface',
          type: 'Software Loopback',
          mtu: 65536,
          speed: 0,
          adminStatus: InterfaceStatus.up,
          operStatus: InterfaceStatus.up,
        ),
        NetworkInterface(
          index: 2,
          name: 'eth0',
          description: 'Ethernet Interface',
          type: 'Ethernet',
          mtu: 1500,
          speed: 1000000000,
          physicalAddress: '00:11:22:33:44:55',
          adminStatus: InterfaceStatus.up,
          operStatus: InterfaceStatus.up,
        ),
      ];
      
      return Right(interfaces);
    } catch (e) {
      return Left(SnmpFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<NetworkInterface>>> getInterfaceCounters({
    required String targetAddress,
    int port = 161,
    String community = 'public',
    int timeout = 5000,
  }) async {
    try {
      // Mock interface counters
      final interfaces = [
        NetworkInterface(
          index: 1,
          name: 'lo',
          description: 'Loopback Interface',
          type: 'Software Loopback',
          counters: InterfaceCounters(
            inOctets: 1024000,
            outOctets: 1024000,
            inUcastPkts: 1000,
            outUcastPkts: 1000,
          ),
        ),
        NetworkInterface(
          index: 2,
          name: 'eth0',
          description: 'Ethernet Interface',
          type: 'Ethernet',
          counters: InterfaceCounters(
            inOctets: 50240000,
            outOctets: 25120000,
            inUcastPkts: 45000,
            outUcastPkts: 32000,
            inErrors: 5,
            outErrors: 2,
          ),
        ),
      ];
      
      return Right(interfaces);
    } catch (e) {
      return Left(SnmpFailure(e.toString()));
    }
  }
}
