import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/custom_button.dart';

class ApprovalPage extends StatefulWidget {
  const ApprovalPage({super.key});

  @override
  State<ApprovalPage> createState() => _ApprovalPageState();
}

class _ApprovalPageState extends State<ApprovalPage> {
  final List<Map<String, dynamic>> _pendingApprovals = [
    {
      'id': '1',
      'visitorName': 'John Doe',
      'visitorPhone': '9876543210',
      'purpose': 'Delivery - Amazon Package',
      'guardName': 'Ramesh Kumar',
      'time': '10:30 AM',
      'photo': null,
    },
    {
      'id': '2',
      'visitorName': 'Jane Smith',
      'visitorPhone': '9876543211',
      'purpose': 'Personal Visit',
      'guardName': 'Suresh Singh',
      'time': '11:15 AM',
      'photo': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visitor Approvals'),
      ),
      body: _pendingApprovals.isEmpty
          ? const EmptyState(
              icon: Icons.check_circle,
              title: 'No Pending Approvals',
              message: 'All visitor requests have been processed',
            )
          : RefreshIndicator(
              onRefresh: _refreshData,
              child: ListView.builder(
                padding: const EdgeInsets.all(AppConstants.spacingM),
                itemCount: _pendingApprovals.length,
                itemBuilder: (context, index) {
                  return _buildApprovalCard(_pendingApprovals[index]);
                },
              ),
            ),
    );
  }

  Widget _buildApprovalCard(Map<String, dynamic> visitor) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Visitor Photo & Name
            Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppTheme.lightGray,
                    borderRadius: BorderRadius.circular(AppConstants.radiusM),
                    border: Border.all(color: AppTheme.mediumGray),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: AppTheme.mediumGray,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingM),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visitor['visitorName'],
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppConstants.spacingXS),
                      Text(
                        visitor['visitorPhone'],
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                      ),
                      const SizedBox(height: AppConstants.spacingXS),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spacingS,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.warning.withOpacity(0.1),
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusS),
                        ),
                        child: Text(
                          visitor['time'],
                          style: const TextStyle(
                            color: AppTheme.warning,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(height: AppConstants.spacingL),

            // Visitor Details
            _buildDetailRow(Icons.description, 'Purpose', visitor['purpose']),
            const SizedBox(height: AppConstants.spacingS),
            _buildDetailRow(
                Icons.security, 'Verified by', visitor['guardName']),

            const SizedBox(height: AppConstants.spacingL),

            // Comment Field
            TextField(
              decoration: const InputDecoration(
                labelText: 'Add Comment (Optional)',
                hintText: 'e.g., Please come to main door',
                prefixIcon: Icon(Icons.comment),
              ),
              maxLines: 2,
            ),

            const SizedBox(height: AppConstants.spacingL),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'Reject',
                    onPressed: () => _handleReject(visitor),
                    isOutlined: true,
                    backgroundColor: AppTheme.error,
                    icon: Icons.cancel,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingM),
                Expanded(
                  child: CustomButton(
                    text: 'Approve',
                    onPressed: () => _handleApprove(visitor),
                    icon: Icons.check_circle,
                    backgroundColor: AppTheme.success,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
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
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Future<void> _handleApprove(Map<String, dynamic> visitor) async {
    // TODO: Update Firebase
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${visitor['visitorName']} approved'),
        backgroundColor: AppTheme.success,
      ),
    );
    setState(() {
      _pendingApprovals.removeWhere((v) => v['id'] == visitor['id']);
    });
  }

  Future<void> _handleReject(Map<String, dynamic> visitor) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Visitor?'),
        content:
            Text('Are you sure you want to reject ${visitor['visitorName']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
            child: const Text('Reject'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      // TODO: Update Firebase
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${visitor['visitorName']} rejected'),
          backgroundColor: AppTheme.error,
        ),
      );
      setState(() {
        _pendingApprovals.removeWhere((v) => v['id'] == visitor['id']);
      });
    }
  }

  Future<void> _refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() {});
  }
}
