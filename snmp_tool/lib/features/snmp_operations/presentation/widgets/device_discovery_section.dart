import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/themes/app_theme.dart';

class DeviceDiscoverySection extends StatefulWidget {
  const DeviceDiscoverySection({super.key});

  @override
  State<DeviceDiscoverySection> createState() => _DeviceDiscoverySectionState();
}

class _DeviceDiscoverySectionState extends State<DeviceDiscoverySection> {
  final TextEditingController _networkController = TextEditingController(text: '192.168.1.0/24');
  final TextEditingController _communityController = TextEditingController(text: 'public');
  bool _isScanning = false;
  List<Map<String, dynamic>> _discoveredDevices = [];

  @override
  void dispose() {
    _networkController.dispose();
    _communityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Network Device Discovery',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Gap(8),
            Text(
              'Scan your network to discover SNMP-enabled devices',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const Gap(24),
            
            // Configuration Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Scan Configuration',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Gap(16),
                    
                    TextField(
                      controller: _networkController,
                      decoration: const InputDecoration(
                        labelText: 'Network Range',
                        hintText: '192.168.1.0/24',
                        prefixIcon: Icon(Icons.network_check),
                      ),
                    ),
                    const Gap(16),
                    
                    TextField(
                      controller: _communityController,
                      decoration: const InputDecoration(
                        labelText: 'SNMP Community',
                        hintText: 'public',
                        prefixIcon: Icon(Icons.key),
                      ),
                    ),
                    const Gap(16),
                    
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _isScanning ? null : _startDiscovery,
                        icon: _isScanning 
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.search),
                        label: Text(_isScanning ? 'Scanning...' : 'Start Discovery'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const Gap(24),
            
            // Results Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Discovered Devices (${_discoveredDevices.length})',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (_discoveredDevices.isNotEmpty)
                  TextButton.icon(
                    onPressed: _clearResults,
                    icon: const Icon(Icons.clear),
                    label: const Text('Clear'),
                  ),
              ],
            ),
            const Gap(16),
            
            // Device List
            Expanded(
              child: _buildDeviceList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeviceList() {
    if (_discoveredDevices.isEmpty && !_isScanning) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.devices_outlined, size: 64, color: Colors.grey[400]),
            const Gap(16),
            Text(
              'No devices discovered yet',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const Gap(8),
            Text(
              'Start a network scan to discover SNMP devices',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: _discoveredDevices.length,
      itemBuilder: (context, index) {
        final device = _discoveredDevices[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppTheme.successColor.withOpacity(0.1),
              child: Icon(
                Icons.router,
                color: AppTheme.successColor,
              ),
            ),
            title: Text(device['name'] ?? device['ip']),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('IP: ${device['ip']}'),
                if (device['description'] != null)
                  Text('Description: ${device['description']}'),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.info_outline),
                  onPressed: () => _showDeviceDetails(device),
                  tooltip: 'Device Details',
                ),
                IconButton(
                  icon: const Icon(Icons.network_check),
                  onPressed: () => _testDevice(device),
                  tooltip: 'Test Connection',
                ),
              ],
            ),
            isThreeLine: device['description'] != null,
          ),
        );
      },
    );
  }

  void _startDiscovery() {
    setState(() {
      _isScanning = true;
      _discoveredDevices.clear();
    });

    // Simulate network discovery
    Future.delayed(const Duration(seconds: 1), () {
      _addMockDevice('192.168.1.1', 'Router', 'Cisco Router - Main Gateway');
    });

    Future.delayed(const Duration(seconds: 2), () {
      _addMockDevice('192.168.1.10', 'Switch', 'Netgear 24-port Switch');
    });

    Future.delayed(const Duration(seconds: 3), () {
      _addMockDevice('192.168.1.100', 'Server', 'Linux Server - Web Services');
    });

    Future.delayed(const Duration(seconds: 3, milliseconds: 500), () {
      setState(() {
        _isScanning = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Discovery completed. Found ${_discoveredDevices.length} devices.'),
          backgroundColor: AppTheme.successColor,
        ),
      );
    });
  }

  void _addMockDevice(String ip, String name, String description) {
    setState(() {
      _discoveredDevices.add({
        'ip': ip,
        'name': name,
        'description': description,
        'community': _communityController.text,
        'status': 'online',
        'responseTime': '${(50 + (ip.hashCode % 100))}ms',
      });
    });
  }

  void _clearResults() {
    setState(() {
      _discoveredDevices.clear();
    });
  }

  void _showDeviceDetails(Map<String, dynamic> device) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(device['name'] ?? 'Device Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('IP Address', device['ip']),
            _buildDetailRow('Name', device['name']),
            _buildDetailRow('Description', device['description']),
            _buildDetailRow('Community', device['community']),
            _buildDetailRow('Status', device['status']),
            _buildDetailRow('Response Time', device['responseTime']),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: Navigate to device management page
            },
            child: const Text('Manage Device'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(value ?? 'N/A'),
          ),
        ],
      ),
    );
  }

  void _testDevice(Map<String, dynamic> device) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            Gap(16),
            Text('Testing connection...'),
          ],
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop();
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Connection to ${device['ip']} successful!'),
          backgroundColor: AppTheme.successColor,
        ),
      );
    });
  }
}
