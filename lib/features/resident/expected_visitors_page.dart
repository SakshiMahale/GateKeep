import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';

class ExpectedVisitorsPage extends StatefulWidget {
  const ExpectedVisitorsPage({super.key});

  @override
  State<ExpectedVisitorsPage> createState() => _ExpectedVisitorsPageState();
}

class _ExpectedVisitorsPageState extends State<ExpectedVisitorsPage> {
  final List<Map<String, dynamic>> _expectedVisitors = [
    {
      'id': '1',
      'name': 'Sarah Johnson',
      'phone': '9876543213',
      'purpose': 'House Cleaning',
      'approvedAt': '09:30 AM',
      'status': 'Approved',
    },
    {
      'id': '2',
      'name': 'David Brown',
      'phone': '9876543214',
      'purpose': 'Plumbing Work',
      'approvedAt': '10:00 AM',
      'status': 'Approved',
    },
    {
      'id': '3',
      'name': 'Emma Wilson',
      'phone': '9876543215',
      'purpose': 'Personal Visit',
      'approvedAt': '02:30 PM',
      'status': 'Approved',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expected Visitors'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Chip(
                label: Text(
                  '${_expectedVisitors.length} Expected',
                  style: const TextStyle(color: AppTheme.white, fontSize: 12),
                ),
                backgroundColor: AppTheme.info,
              ),
            ),
          ),
        ],
      ),
      body: _expectedVisitors.isEmpty
          ? const EmptyState(
              icon: Icons.event,
              title: 'No Expected Visitors',
              message: 'You have no approved visitors today',
            )
          : RefreshIndicator(
              onRefresh: _refreshData,
              child: ListView.builder(
                padding: const EdgeInsets.all(AppConstants.spacingM),
                itemCount: _expectedVisitors.length,
                itemBuilder: (context, index) {
                  return _buildVisitorCard(_expectedVisitors[index]);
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
                  backgroundColor: AppTheme.success.withOpacity(0.2),
                  radius: 24,
                  child: const Icon(Icons.person, color: AppTheme.success),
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingS,
                    vertical: AppConstants.spacingXS,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.check_circle,
                          color: AppTheme.success, size: 14),
                      SizedBox(width: 4),
                      Text(
                        'Approved',
                        style: TextStyle(
                          color: AppTheme.success,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: AppConstants.spacingL),
            Row(
              children: [
                Icon(Icons.description, size: 18, color: AppTheme.mediumGray),
                const SizedBox(width: AppConstants.spacingS),
                Text(
                  'Purpose: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textSecondary,
                  ),
                ),
                Expanded(
                  child: Text(
                    visitor['purpose'],
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingS),
            Row(
              children: [
                Icon(Icons.access_time, size: 18, color: AppTheme.mediumGray),
                const SizedBox(width: AppConstants.spacingS),
                Text(
                  'Approved at: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textSecondary,
                  ),
                ),
                Text(
                  visitor['approvedAt'],
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingM),
            Container(
              padding: const EdgeInsets.all(AppConstants.spacingS),
              decoration: BoxDecoration(
                color: AppTheme.info.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusS),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline,
                      color: AppTheme.info, size: 16),
                  const SizedBox(width: AppConstants.spacingS),
                  Expanded(
                    child: Text(
                      'Waiting for visitor to arrive at gate',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.info,
                            fontWeight: FontWeight.w600,
                          ),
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

  Future<void> _refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() {});
  }
}
