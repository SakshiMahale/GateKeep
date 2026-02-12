import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/custom_button.dart';

class VisitorCheckinPage extends StatefulWidget {
  const VisitorCheckinPage({super.key});

  @override
  State<VisitorCheckinPage> createState() => _VisitorCheckinPageState();
}

class _VisitorCheckinPageState extends State<VisitorCheckinPage> {
  final List<Map<String, dynamic>> _approvedVisitors = [
    {
      'id': '1',
      'name': 'John Doe',
      'flat': 'A-101',
      'purpose': 'Delivery',
      'approvedAt': '10:35 AM',
    },
    {
      'id': '2',
      'name': 'Mike Wilson',
      'flat': 'C-304',
      'purpose': 'Personal Visit',
      'approvedAt': '11:20 AM',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Check-In Visitors'),
      ),
      body: _approvedVisitors.isEmpty
          ? const EmptyState(
              icon: Icons.check_circle_outline,
              title: 'No Approved Visitors',
              message: 'All approved visitors have been checked in',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              itemCount: _approvedVisitors.length,
              itemBuilder: (context, index) {
                return _buildVisitorCard(_approvedVisitors[index]);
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
                    color: AppTheme.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                  child: const Text(
                    'Approved',
                    style: TextStyle(
                      color: AppTheme.success,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingM),
            Text(
              'Purpose: ${visitor['purpose']}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              'Approved at: ${visitor['approvedAt']}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            CustomButton(
              text: 'Check-In Now',
              onPressed: () => _handleCheckIn(visitor),
              icon: Icons.login,
              backgroundColor: AppTheme.success,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleCheckIn(Map<String, dynamic> visitor) async {
    // TODO: Update Firebase
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${visitor['name']} checked in successfully'),
        backgroundColor: AppTheme.success,
      ),
    );
    setState(() {
      _approvedVisitors.removeWhere((v) => v['id'] == visitor['id']);
    });
  }
}
