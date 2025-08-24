import 'package:equatable/equatable.dart';

/// Types of SNMP operations
enum SnmpOperationType {
  get,
  getNext,
  getBulk,
  set,
  walk,
  trap,
}

/// SNMP request entity
class SnmpRequest extends Equatable {
  final String id;
  final String targetAddress;
  final int port;
  final String community;
  final SnmpOperationType operation;
  final List<String> oids;
  final Map<String, dynamic>? setValues;
  final int timeout;
  final int retries;
  final DateTime timestamp;

  SnmpRequest({
    required this.id,
    required this.targetAddress,
    this.port = 161,
    this.community = 'public',
    required this.operation,
    required this.oids,
    this.setValues,
    this.timeout = 5000,
    this.retries = 3,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  SnmpRequest copyWith({
    String? id,
    String? targetAddress,
    int? port,
    String? community,
    SnmpOperationType? operation,
    List<String>? oids,
    Map<String, dynamic>? setValues,
    int? timeout,
    int? retries,
    DateTime? timestamp,
  }) {
    return SnmpRequest(
      id: id ?? this.id,
      targetAddress: targetAddress ?? this.targetAddress,
      port: port ?? this.port,
      community: community ?? this.community,
      operation: operation ?? this.operation,
      oids: oids ?? this.oids,
      setValues: setValues ?? this.setValues,
      timeout: timeout ?? this.timeout,
      retries: retries ?? this.retries,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  List<Object?> get props => [
        id,
        targetAddress,
        port,
        community,
        operation,
        oids,
        setValues,
        timeout,
        retries,
        timestamp,
      ];
}

/// SNMP response entity
class SnmpResponse extends Equatable {
  final String requestId;
  final bool isSuccess;
  final List<SnmpVariable> variables;
  final String? errorMessage;
  final int? errorCode;
  final DateTime timestamp;
  final Duration responseTime;

  SnmpResponse({
    required this.requestId,
    required this.isSuccess,
    this.variables = const [],
    this.errorMessage,
    this.errorCode,
    DateTime? timestamp,
    Duration? responseTime,
  })  : timestamp = timestamp ?? DateTime.now(),
        responseTime = responseTime ?? Duration.zero;

  @override
  List<Object?> get props => [
        requestId,
        isSuccess,
        variables,
        errorMessage,
        errorCode,
        timestamp,
        responseTime,
      ];
}

/// SNMP variable (OID-value pair)
class SnmpVariable extends Equatable {
  final String oid;
  final dynamic value;
  final SnmpDataType dataType;
  final String? name;
  final String? description;

  const SnmpVariable({
    required this.oid,
    required this.value,
    required this.dataType,
    this.name,
    this.description,
  });

  SnmpVariable copyWith({
    String? oid,
    dynamic value,
    SnmpDataType? dataType,
    String? name,
    String? description,
  }) {
    return SnmpVariable(
      oid: oid ?? this.oid,
      value: value ?? this.value,
      dataType: dataType ?? this.dataType,
      name: name ?? this.name,
      description: description ?? this.description,
    );
  }

  @override
  List<Object?> get props => [oid, value, dataType, name, description];
}

/// SNMP data types
enum SnmpDataType {
  integer,
  octetString,
  objectIdentifier,
  ipAddress,
  counter32,
  gauge32,
  timeTicks,
  opaque,
  counter64,
  noSuchObject,
  noSuchInstance,
  endOfMibView,
  null_,
}

/// Extension to get string representation of SNMP data types
extension SnmpDataTypeExtension on SnmpDataType {
  String get displayName {
    switch (this) {
      case SnmpDataType.integer:
        return 'Integer';
      case SnmpDataType.octetString:
        return 'Octet String';
      case SnmpDataType.objectIdentifier:
        return 'Object Identifier';
      case SnmpDataType.ipAddress:
        return 'IP Address';
      case SnmpDataType.counter32:
        return 'Counter32';
      case SnmpDataType.gauge32:
        return 'Gauge32';
      case SnmpDataType.timeTicks:
        return 'Time Ticks';
      case SnmpDataType.opaque:
        return 'Opaque';
      case SnmpDataType.counter64:
        return 'Counter64';
      case SnmpDataType.noSuchObject:
        return 'No Such Object';
      case SnmpDataType.noSuchInstance:
        return 'No Such Instance';
      case SnmpDataType.endOfMibView:
        return 'End of MIB View';
      case SnmpDataType.null_:
        return 'Null';
    }
  }
}
