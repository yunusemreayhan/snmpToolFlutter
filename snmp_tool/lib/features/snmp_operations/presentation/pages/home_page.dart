import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/themes/app_theme.dart';
import '../widgets/snmp_operation_card.dart';
import '../widgets/device_discovery_section.dart';
import '../widgets/recent_operations_section.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _selectedIndex = 0;

  final List<NavigationDestination> _destinations = [
    const NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Dashboard',
    ),
    const NavigationDestination(
      icon: Icon(Icons.search_outlined),
      selectedIcon: Icon(Icons.search),
      label: 'Discovery',
    ),
    const NavigationDestination(
      icon: Icon(Icons.network_check_outlined),
      selectedIcon: Icon(Icons.network_check),
      label: 'Operations',
    ),
    const NavigationDestination(
      icon: Icon(Icons.monitor_outlined),
      selectedIcon: Icon(Icons.monitor),
      label: 'Monitoring',
    ),
    const NavigationDestination(
      icon: Icon(Icons.folder_outlined),
      selectedIcon: Icon(Icons.folder),
      label: 'MIB Browser',
    ),
    const NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: 'Settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.network_wifi,
              color: AppTheme.onPrimaryColor,
            ),
            const Gap(8),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Refresh functionality
            },
            tooltip: 'Refresh',
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Notifications
            },
            tooltip: 'Notifications',
          ),
          const Gap(8),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: _destinations,
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboard();
      case 1:
        return _buildDiscovery();
      case 2:
        return _buildOperations();
      case 3:
        return _buildMonitoring();
      case 4:
        return _buildMibBrowser();
      case 5:
        return _buildSettings();
      default:
        return _buildDashboard();
    }
  }

  Widget _buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to SNMP Network Tool',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Gap(8),
          Text(
            'Manage and monitor your network devices with ease',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const Gap(24),
          
          // Quick Actions
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const Gap(16),
          
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.5,
            children: [
              SnmpOperationCard(
                title: 'SNMP GET',
                description: 'Retrieve values from devices',
                icon: Icons.download_outlined,
                color: AppTheme.infoColor,
                onTap: () => _showSnmpGetDialog(),
              ),
              SnmpOperationCard(
                title: 'SNMP SET',
                description: 'Configure device parameters',
                icon: Icons.upload_outlined,
                color: AppTheme.warningColor,
                onTap: () => _showSnmpSetDialog(),
              ),
              SnmpOperationCard(
                title: 'SNMP WALK',
                description: 'Browse MIB tree structure',
                icon: Icons.account_tree_outlined,
                color: AppTheme.successColor,
                onTap: () => _showSnmpWalkDialog(),
              ),
              SnmpOperationCard(
                title: 'Device Discovery',
                description: 'Find SNMP devices on network',
                icon: Icons.radar_outlined,
                color: AppTheme.primaryColor,
                onTap: () {
                  setState(() {
                    _selectedIndex = 1;
                  });
                },
              ),
            ],
          ),
          
          const Gap(32),
          
          // Recent Operations
          const RecentOperationsSection(),
          
          const Gap(32),
          
          // Device Status Summary
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.devices, color: AppTheme.primaryColor),
                      const Gap(8),
                      Text(
                        'Device Status Overview',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatusItem('Online', '12', AppTheme.successColor),
                      _buildStatusItem('Offline', '3', AppTheme.errorColor),
                      _buildStatusItem('Unknown', '1', AppTheme.interfaceUnknownColor),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusItem(String label, String count, Color color) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              count,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const Gap(8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildDiscovery() {
    return const DeviceDiscoverySection();
  }

  Widget _buildOperations() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.network_check, size: 64, color: Colors.grey),
          Gap(16),
          Text(
            'SNMP Operations',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Gap(8),
          Text('Perform GET, SET, WALK operations here'),
        ],
      ),
    );
  }

  Widget _buildMonitoring() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.monitor, size: 64, color: Colors.grey),
          Gap(16),
          Text(
            'Device Monitoring',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Gap(8),
          Text('Monitor device performance and status'),
        ],
      ),
    );
  }

  Widget _buildMibBrowser() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open, size: 64, color: Colors.grey),
          Gap(16),
          Text(
            'MIB Browser',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Gap(8),
          Text('Browse MIB tree and OID information'),
        ],
      ),
    );
  }

  Widget _buildSettings() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings, size: 64, color: Colors.grey),
          Gap(16),
          Text(
            'Settings',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Gap(8),
          Text('Configure application settings'),
        ],
      ),
    );
  }

  void _showSnmpGetDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('SNMP GET Operation'),
        content: const Text('SNMP GET dialog will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSnmpSetDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('SNMP SET Operation'),
        content: const Text('SNMP SET dialog will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSnmpWalkDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('SNMP WALK Operation'),
        content: const Text('SNMP WALK dialog will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
