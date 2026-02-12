import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';

class PendingApprovalPage extends StatefulWidget {
  const PendingApprovalPage({super.key});

  @override
  State<PendingApprovalPage> createState() => _PendingApprovalPageState();
}

class _PendingApprovalPageState extends State<PendingApprovalPage> {
  // TODO: Fetch from Firebase
  final List<Map<String, dynamic>> _pendingVisitors = [
    {
      'name': 'John Doe',
      'phone': '9876543210',
      'flat': 'A-101',
      'purpose': 'Delivery',
      'time': '10:30 AM',
      'status': 'pending',
    },
    {
      'name': 'Jane Smith',
      'phone': '9876543211',
      'flat': 'B-205',
      'purpose': 'Personal Visit',
      'time': '11:15 AM',
      'status': 'pending',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pending Approvals'),
      ),
      body: _pendingVisitors.isEmpty
          ? const EmptyState(
              icon: Icons.check_circle_outline,
              title: 'All Clear!',
              message: 'No pending approvals at the moment',
            )
          : RefreshIndicator(
              onRefresh: _refreshData,
              child: ListView.builder(
                padding: const EdgeInsets.all(AppConstants.spacingM),
                itemCount: _pendingVisitors.length,
                itemBuilder: (context, index) {
                  return _buildVisitorCard(_pendingVisitors[index]);
                },
              ),
            ),
    );
  }

  Widget _buildVisitorCard(Map<String, dynamic> visitor) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.warning.withOpacity(0.2),
                  radius: 24,
                  child: Text(
                    visitor['name'][0],
                    style: const TextStyle(
                      color: AppTheme.warning,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spacingM),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visitor['name'],
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        visitor['phone'],
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: AppConstants.spacingL),
            _buildInfoRow(Icons.home, 'Flat', visitor['flat']),
            const SizedBox(height: AppConstants.spacingS),
            _buildInfoRow(Icons.description, 'Purpose', visitor['purpose']),
            const SizedBox(height: AppConstants.spacingS),
            _buildInfoRow(Icons.access_time, 'Time', visitor['time']),
            const SizedBox(height: AppConstants.spacingM),
            Container(
              padding: const EdgeInsets.all(AppConstants.spacingS),
              decoration: BoxDecoration(
                color: AppTheme.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusS),
              ),
              child: Row(
                children: [
                  const Icon(Icons.pending_actions,
                      color: AppTheme.warning, size: 16),
                  const SizedBox(width: AppConstants.spacingS),
                  Text(
                    'Waiting for resident approval',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.warning,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppTheme.mediumGray),
        const SizedBox(width: AppConstants.spacingS),
        Text(
          '$label: ',
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            color: AppTheme.textSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Future<void> _refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() {});
  }
}
