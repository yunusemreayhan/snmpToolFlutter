/// Application-wide constants for the SNMP Tool
class AppConstants {
  // App Information
  static const String appName = 'SNMP Network Tool';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Professional SNMP tool for network device management';

  // SNMP Constants
  static const int defaultSnmpPort = 161;
  static const int defaultTrapPort = 162;
  static const String defaultCommunity = 'public';
  static const int defaultTimeout = 5000; // milliseconds
  static const int defaultRetries = 3;

  // Network Discovery
  static const int defaultPingTimeout = 1000;
  static const int maxConcurrentPings = 50;

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 4.0;

  // Storage Keys
  static const String deviceHistoryBox = 'device_history';
  static const String settingsBox = 'settings';
  static const String mibCacheBox = 'mib_cache';

  // Common OIDs
  static const Map<String, String> commonOids = {
    'sysDescr': '1.3.6.1.2.1.1.1.0',
    'sysObjectID': '1.3.6.1.2.1.1.2.0',
    'sysUpTime': '1.3.6.1.2.1.1.3.0',
    'sysContact': '1.3.6.1.2.1.1.4.0',
    'sysName': '1.3.6.1.2.1.1.5.0',
    'sysLocation': '1.3.6.1.2.1.1.6.0',
    'sysServices': '1.3.6.1.2.1.1.7.0',
    'ifNumber': '1.3.6.1.2.1.2.1.0',
    'ifDescr': '1.3.6.1.2.1.2.2.1.2',
    'ifType': '1.3.6.1.2.1.2.2.1.3',
    'ifMtu': '1.3.6.1.2.1.2.2.1.4',
    'ifSpeed': '1.3.6.1.2.1.2.2.1.5',
    'ifPhysAddress': '1.3.6.1.2.1.2.2.1.6',
    'ifAdminStatus': '1.3.6.1.2.1.2.2.1.7',
    'ifOperStatus': '1.3.6.1.2.1.2.2.1.8',
  };

  // SNMP Error Codes
  static const Map<int, String> snmpErrorCodes = {
    0: 'No Error',
    1: 'Too Big',
    2: 'No Such Name',
    3: 'Bad Value',
    4: 'Read Only',
    5: 'General Error',
    6: 'No Access',
    7: 'Wrong Type',
    8: 'Wrong Length',
    9: 'Wrong Encoding',
    10: 'Wrong Value',
    11: 'No Creation',
    12: 'Inconsistent Value',
    13: 'Resource Unavailable',
    14: 'Commit Failed',
    15: 'Undo Failed',
    16: 'Authorization Error',
    17: 'Not Writable',
    18: 'Inconsistent Name',
  };
}
