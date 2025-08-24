import 'package:equatable/equatable.dart';

/// Represents an SNMP-enabled network device
class SnmpDevice extends Equatable {
  final String id;
  final String ipAddress;
  final int port;
  final String community;
  final String? name;
  final String? description;
  final String? location;
  final String? contact;
  final String? sysObjectId;
  final DateTime? lastSeen;
  final bool isReachable;
  final Map<String, dynamic> systemInfo;
  final List<NetworkInterface> interfaces;

  const SnmpDevice({
    required this.id,
    required this.ipAddress,
    this.port = 161,
    this.community = 'public',
    this.name,
    this.description,
    this.location,
    this.contact,
    this.sysObjectId,
    this.lastSeen,
    this.isReachable = false,
    this.systemInfo = const {},
    this.interfaces = const [],
  });

  SnmpDevice copyWith({
    String? id,
    String? ipAddress,
    int? port,
    String? community,
    String? name,
    String? description,
    String? location,
    String? contact,
    String? sysObjectId,
    DateTime? lastSeen,
    bool? isReachable,
    Map<String, dynamic>? systemInfo,
    List<NetworkInterface>? interfaces,
  }) {
    return SnmpDevice(
      id: id ?? this.id,
      ipAddress: ipAddress ?? this.ipAddress,
      port: port ?? this.port,
      community: community ?? this.community,
      name: name ?? this.name,
      description: description ?? this.description,
      location: location ?? this.location,
      contact: contact ?? this.contact,
      sysObjectId: sysObjectId ?? this.sysObjectId,
      lastSeen: lastSeen ?? this.lastSeen,
      isReachable: isReachable ?? this.isReachable,
      systemInfo: systemInfo ?? this.systemInfo,
      interfaces: interfaces ?? this.interfaces,
    );
  }

  @override
  List<Object?> get props => [
        id,
        ipAddress,
        port,
        community,
        name,
        description,
        location,
        contact,
        sysObjectId,
        lastSeen,
        isReachable,
        systemInfo,
        interfaces,
      ];
}

/// Represents a network interface on an SNMP device
class NetworkInterface extends Equatable {
  final int index;
  final String name;
  final String description;
  final String type;
  final int mtu;
  final int speed;
  final String? physicalAddress;
  final InterfaceStatus adminStatus;
  final InterfaceStatus operStatus;
  final InterfaceCounters counters;

  const NetworkInterface({
    required this.index,
    required this.name,
    required this.description,
    required this.type,
    this.mtu = 0,
    this.speed = 0,
    this.physicalAddress,
    this.adminStatus = InterfaceStatus.unknown,
    this.operStatus = InterfaceStatus.unknown,
    this.counters = const InterfaceCounters.empty(),
  });

  @override
  List<Object?> get props => [
        index,
        name,
        description,
        type,
        mtu,
        speed,
        physicalAddress,
        adminStatus,
        operStatus,
        counters,
      ];
}

/// Interface status enumeration
enum InterfaceStatus {
  up,
  down,
  testing,
  unknown,
  dormant,
  notPresent,
  lowerLayerDown,
}

/// Interface traffic counters
class InterfaceCounters extends Equatable {
  final int inOctets;
  final int outOctets;
  final int inUcastPkts;
  final int outUcastPkts;
  final int inNUcastPkts;
  final int outNUcastPkts;
  final int inDiscards;
  final int outDiscards;
  final int inErrors;
  final int outErrors;
  final DateTime? timestamp;

  InterfaceCounters({
    this.inOctets = 0,
    this.outOctets = 0,
    this.inUcastPkts = 0,
    this.outUcastPkts = 0,
    this.inNUcastPkts = 0,
    this.outNUcastPkts = 0,
    this.inDiscards = 0,
    this.outDiscards = 0,
    this.inErrors = 0,
    this.outErrors = 0,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  const InterfaceCounters.empty()
      : inOctets = 0,
        outOctets = 0,
        inUcastPkts = 0,
        outUcastPkts = 0,
        inNUcastPkts = 0,
        outNUcastPkts = 0,
        inDiscards = 0,
        outDiscards = 0,
        inErrors = 0,
        outErrors = 0,
        timestamp = null;

  @override
  List<Object?> get props => [
        inOctets,
        outOctets,
        inUcastPkts,
        outUcastPkts,
        inNUcastPkts,
        outNUcastPkts,
        inDiscards,
        outDiscards,
        inErrors,
        outErrors,
        timestamp,
      ];
}
