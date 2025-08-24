# SNMP Network Tool

A comprehensive Flutter-based SNMP (Simple Network Management Protocol) tool for network device management and monitoring. This application provides a modern, cross-platform interface for performing SNMP operations, discovering network devices, and monitoring network infrastructure.

## 🚀 Features

### Core SNMP Operations
- **SNMP GET**: Retrieve specific values from network devices
- **SNMP SET**: Configure device parameters and settings
- **SNMP WALK**: Browse and explore MIB tree structures
- **SNMP GETNEXT**: Sequential OID retrieval
- **SNMP GETBULK**: Efficient bulk data retrieval

### Network Management
- **Device Discovery**: Automatic network scanning to find SNMP-enabled devices
- **Device Monitoring**: Real-time monitoring of device status and performance
- **Interface Management**: Monitor network interface statistics and status
- **MIB Browser**: Navigate and explore Management Information Base structures

### Advanced Features
- **Configuration Backup**: Export and import device configurations
- **SNMP Trap Receiver**: Monitor and log SNMP trap notifications
- **Historical Data**: Track operation history and device performance over time
- **Multi-platform Support**: Linux (primary), Android, iOS support

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

### Project Structure
```
lib/
├── core/                           # Core application components
│   ├── constants/                  # Application-wide constants
│   │   └── app_constants.dart     # SNMP OIDs, error codes, defaults
│   ├── errors/                     # Error handling
│   │   └── failures.dart          # Failure types and definitions
│   ├── network/                    # Network utilities
│   ├── utils/                      # Utility functions
│   └── themes/                     # UI themes and styling
│       └── app_theme.dart         # Material Design theme configuration
│
├── features/                       # Feature-based modules
│   ├── snmp_operations/           # Core SNMP functionality
│   │   ├── data/                  # Data layer
│   │   │   ├── datasources/       # Remote/local data sources
│   │   │   │   └── snmp_remote_datasource.dart
│   │   │   ├── models/            # Data transfer objects
│   │   │   └── repositories/      # Repository implementations
│   │   │       └── snmp_repository_impl.dart
│   │   ├── domain/                # Business logic layer
│   │   │   ├── entities/          # Core business entities
│   │   │   │   ├── snmp_device.dart
│   │   │   │   └── snmp_request.dart
│   │   │   ├── repositories/      # Repository interfaces
│   │   │   │   └── snmp_repository.dart
│   │   │   └── usecases/          # Business use cases
│   │   └── presentation/          # UI layer
│   │       ├── pages/             # Screen/page widgets
│   │       │   └── home_page.dart
│   │       ├── widgets/           # Reusable UI components
│   │       │   ├── snmp_operation_card.dart
│   │       │   ├── device_discovery_section.dart
│   │       │   └── recent_operations_section.dart
│   │       └── providers/         # State management (Riverpod)
│   │
│   ├── device_discovery/          # Network device discovery
│   ├── mib_browser/              # MIB tree navigation
│   ├── device_monitoring/        # Real-time device monitoring
│   ├── trap_receiver/            # SNMP trap handling
│   └── config_backup/            # Configuration management
│
├── shared/                        # Shared components
│   ├── widgets/                   # Common UI widgets
│   └── services/                  # Shared services
│
└── main.dart                      # Application entry point
```

### Architecture Layers

#### 1. Presentation Layer
- **Pages**: Complete screen implementations
- **Widgets**: Reusable UI components
- **Providers**: State management using Riverpod
- **Themes**: Consistent Material Design styling

#### 2. Domain Layer
- **Entities**: Core business objects (SnmpDevice, SnmpRequest, NetworkInterface)
- **Repositories**: Abstract interfaces for data access
- **Use Cases**: Business logic implementation
- **Failures**: Error handling and validation

#### 3. Data Layer
- **Data Sources**: Remote SNMP operations, local storage
- **Models**: Data transfer objects with JSON serialization
- **Repository Implementations**: Concrete data access implementations

## 🛠️ Technology Stack

### Framework & Languages
- **Flutter**: Cross-platform UI framework
- **Dart**: Primary programming language

### Key Dependencies
- **flutter_riverpod**: State management and dependency injection
- **hive**: Local storage and caching
- **dartz**: Functional programming utilities
- **equatable**: Value equality comparisons
- **logger**: Structured logging
- **go_router**: Navigation and routing

### SNMP & Networking
- **dart_snmp**: SNMP protocol implementation
- **network_info_plus**: Network interface information
- **network_discovery**: Device discovery utilities

### UI & UX
- **Material Design 3**: Modern UI components
- **gap**: Consistent spacing
- **fl_chart**: Data visualization and charts
- **animated_text_kit**: UI animations

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Platform-specific requirements:
  - **Linux**: GTK development libraries
  - **Android**: Android SDK, Android Studio
  - **iOS**: Xcode, iOS SDK

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd snmp_tool
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   # For Linux (primary target)
   flutter run -d linux
   
   # For Android
   flutter run -d android
   
   # For iOS
   flutter run -d ios
   ```

### Building for Production

```bash
# Linux
flutter build linux --release

# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 📱 User Interface

### Dashboard
- **Quick Actions**: Direct access to common SNMP operations
- **Device Status**: Overview of monitored devices
- **Recent Operations**: History of SNMP requests and responses
- **Network Statistics**: Real-time network performance metrics

### Device Discovery
- **Network Scanning**: Automatic discovery of SNMP-enabled devices
- **Device Details**: Comprehensive device information display
- **Connection Testing**: Validate SNMP connectivity
- **Device Management**: Add, edit, and organize discovered devices

### SNMP Operations
- **Interactive Forms**: User-friendly SNMP operation interfaces
- **Real-time Results**: Immediate display of operation results
- **History Tracking**: Maintain logs of all SNMP operations
- **Bulk Operations**: Perform operations on multiple devices

### MIB Browser
- **Tree Navigation**: Hierarchical MIB structure exploration
- **OID Lookup**: Search and resolve Object Identifiers
- **Value Display**: Show current values for MIB objects
- **Custom MIBs**: Load and browse custom MIB files

## 🔧 Configuration

### SNMP Settings
- **Default Community**: `public` (configurable)
- **Default Port**: `161` for SNMP, `162` for traps
- **Timeout**: `5000ms` (configurable)
- **Retry Count**: `3` attempts (configurable)

### Network Discovery
- **Default Range**: `192.168.1.0/24`
- **Concurrent Scans**: Up to 50 simultaneous connections
- **Scan Timeout**: `1000ms` per host

### Application Settings
- **Theme**: Light/Dark mode support
- **Logging Level**: Configurable log verbosity
- **Storage**: Local Hive database for persistence
- **Export Formats**: CSV, JSON for data export

## 🧪 Testing

### Running Tests
```bash
# Unit tests
flutter test

# Integration tests
flutter test integration_test/

# Widget tests
flutter test test/widget_test.dart
```

### Test Coverage
- Unit tests for business logic
- Widget tests for UI components
- Integration tests for SNMP operations
- Mock implementations for testing

## 🔍 SNMP Implementation Details

### Supported SNMP Versions
- **SNMPv1**: Basic community-based authentication
- **SNMPv2c**: Enhanced community-based with improved error handling
- **SNMPv3**: (Future implementation) Advanced security features

### Common OIDs
The application includes predefined OIDs for common network objects:
- **System Information**: `1.3.6.1.2.1.1.*`
- **Interface Table**: `1.3.6.1.2.1.2.2.1.*`
- **IP Routing**: `1.3.6.1.2.1.4.*`
- **SNMP Statistics**: `1.3.6.1.2.1.11.*`

### Error Handling
Comprehensive error handling for:
- Network connectivity issues
- SNMP protocol errors
- Authentication failures
- Timeout conditions
- Invalid OID formats

## 🔐 Security Considerations

### SNMP Security
- Community string validation
- Read-only vs read-write access control
- Network isolation recommendations
- Secure credential storage

### Application Security
- Input validation and sanitization
- Secure local data storage
- Network communication encryption (where supported)
- Permission-based access control

## 📊 Data Management

### Local Storage
- **Hive Database**: Fast, lightweight local storage
- **Device Cache**: Store discovered device information
- **Operation History**: Maintain logs of SNMP operations
- **Configuration Backup**: Local backup of device configurations

### Data Export
- **CSV Format**: Tabular data export for analysis
- **JSON Format**: Structured data export for integration
- **Configuration Files**: Device-specific configuration export

## 🤝 Contributing

### Code Style
- Follow Dart/Flutter conventions
- Use meaningful variable and function names
- Implement comprehensive error handling
- Write unit tests for new features
- Document public APIs

### Feature Development
1. Create feature branch from main
2. Implement feature following clean architecture
3. Add comprehensive tests
4. Update documentation
5. Submit pull request

### Bug Reports
Include:
- Flutter version and platform
- Steps to reproduce
- Expected vs actual behavior
- Log files (if applicable)
- Network configuration details

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Flutter team for the excellent cross-platform framework
- SNMP community for protocol specifications and best practices
- Open source contributors for networking and UI libraries
- Network administrators and DevOps engineers for requirements and feedback

## 📞 Support

For support, questions, or feature requests:
- Create an issue in the project repository
- Check the documentation wiki
- Review existing issues and discussions
- Contact the development team

---

**Note for AI Agents**: This project is designed with clean architecture principles, making it easy to understand and extend. Each feature is self-contained with clear boundaries between layers. The codebase follows Flutter best practices and includes comprehensive error handling and logging for debugging purposes.
