import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/themes/app_theme.dart';

class RecentOperationsSection extends StatelessWidget {
  const RecentOperationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.history, color: AppTheme.primaryColor),
                    const Gap(8),
                    Text(
                      'Recent Operations',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to full operations history
                  },
                  child: const Text('View All'),
                ),
              ],
            ),
            const Gap(16),
            
            // Recent operations list
            ..._buildRecentOperations(context),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildRecentOperations(BuildContext context) {
    final operations = [
      {
        'type': 'GET',
        'target': '192.168.1.1',
        'oid': '1.3.6.1.2.1.1.1.0',
        'status': 'success',
        'timestamp': '2 minutes ago',
        'value': 'Cisco Router v15.1',
      },
      {
        'type': 'WALK',
        'target': '192.168.1.10',
        'oid': '1.3.6.1.2.1.2.2.1',
        'status': 'success',
        'timestamp': '5 minutes ago',
        'value': '24 interfaces found',
      },
      {
        'type': 'SET',
        'target': '192.168.1.100',
        'oid': '1.3.6.1.2.1.1.4.0',
        'status': 'failed',
        'timestamp': '8 minutes ago',
        'value': 'Permission denied',
      },
      {
        'type': 'GET',
        'target': '192.168.1.50',
        'oid': '1.3.6.1.2.1.1.3.0',
        'status': 'success',
        'timestamp': '12 minutes ago',
        'value': '1234567890 ticks',
      },
    ];

    return operations.map((operation) => _buildOperationTile(context, operation)).toList();
  }

  Widget _buildOperationTile(BuildContext context, Map<String, dynamic> operation) {
    final isSuccess = operation['status'] == 'success';
    final operationColor = _getOperationColor(operation['type']);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: operationColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              operation['type'],
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: operationColor,
              ),
            ),
          ),
        ),
        title: Text(
          '${operation['target']} • ${operation['oid']}',
          style: const TextStyle(fontSize: 14),
        ),
        subtitle: Text(
          operation['value'],
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Icon(
              isSuccess ? Icons.check_circle : Icons.error,
              color: isSuccess ? AppTheme.successColor : AppTheme.errorColor,
              size: 16,
            ),
            const Gap(2),
            Text(
              operation['timestamp'],
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getOperationColor(String type) {
    switch (type) {
      case 'GET':
        return AppTheme.infoColor;
      case 'SET':
        return AppTheme.warningColor;
      case 'WALK':
        return AppTheme.successColor;
      default:
        return AppTheme.primaryColor;
    }
  }
}
