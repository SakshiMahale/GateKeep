import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/custom_button.dart';

class VisitorCheckoutPage extends StatefulWidget {
  const VisitorCheckoutPage({super.key});

  @override
  State<VisitorCheckoutPage> createState() => _VisitorCheckoutPageState();
}

class _VisitorCheckoutPageState extends State<VisitorCheckoutPage> {
  final List<Map<String, dynamic>> _insideVisitors = [
    {
      'id': '1',
      'name': 'Sarah Johnson',
      'flat': 'B-205',
      'checkedInAt': '09:30 AM',
      'duration': '2h 15m',
    },
    {
      'id': '2',
      'name': 'David Brown',
      'flat': 'A-103',
      'checkedInAt': '10:45 AM',
      'duration': '1h 00m',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Check-Out Visitors'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Chip(
                label: Text(
                  '${_insideVisitors.length} Inside',
                  style: const TextStyle(color: AppTheme.white),
                ),
                backgroundColor: AppTheme.info,
              ),
            ),
          ),
        ],
      ),
      body: _insideVisitors.isEmpty
          ? const EmptyState(
              icon: Icons.exit_to_app,
              title: 'No Visitors Inside',
              message: 'All visitors have checked out',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              itemCount: _insideVisitors.length,
              itemBuilder: (context, index) {
                return _buildVisitorCard(_insideVisitors[index]);
              },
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
                  backgroundColor: AppTheme.info.withOpacity(0.2),
                  radius: 24,
                  child: const Icon(Icons.person, color: AppTheme.info),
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
                        'Flat ${visitor['flat']}',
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
                    color: AppTheme.info.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                  child: const Text(
                    'Inside',
                    style: TextStyle(
                      color: AppTheme.info,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingM),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Checked in at',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                      ),
                      Text(
                        visitor['checkedInAt'],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Duration',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                      ),
                      Text(
                        visitor['duration'],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.info,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingM),
            CustomButton(
              text: 'Check-Out Now',
              onPressed: () => _handleCheckOut(visitor),
              icon: Icons.logout,
              backgroundColor: AppTheme.error,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleCheckOut(Map<String, dynamic> visitor) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Check-Out'),
        content: Text('Check out ${visitor['name']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
            child: const Text('Check-Out'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${visitor['name']} checked out successfully'),
          backgroundColor: AppTheme.success,
        ),
      );
      setState(() {
        _insideVisitors.removeWhere((v) => v['id'] == visitor['id']);
      });
    }
  }
}
