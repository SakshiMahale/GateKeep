import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';

class ResidentHistoryPage extends StatefulWidget {
  const ResidentHistoryPage({super.key});

  @override
  State<ResidentHistoryPage> createState() => _ResidentHistoryPageState();
}

class _ResidentHistoryPageState extends State<ResidentHistoryPage> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _visitHistory = [
    {
      'id': '1',
      'visitorName': 'John Doe',
      'purpose': 'Delivery',
      'date': 'Today, 10:30 AM',
      'status': 'Completed',
      'duration': '1h 15m',
    },
    {
      'id': '2',
      'visitorName': 'Jane Smith',
      'purpose': 'Personal Visit',
      'date': 'Yesterday, 3:00 PM',
      'status': 'Completed',
      'duration': '2h 30m',
    },
    {
      'id': '3',
      'visitorName': 'Mike Johnson',
      'purpose': 'Maintenance',
      'date': '2 days ago, 11:00 AM',
      'status': 'Rejected',
      'duration': '-',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visit History'),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            color: AppTheme.offWhite,
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by visitor name or purpose...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) => setState(() {}),
            ),
          ),

          // History List
          Expanded(
            child: _visitHistory.isEmpty
                ? const EmptyState(
                    icon: Icons.history,
                    title: 'No Visit History',
                    message: 'Your visitor history will appear here',
                  )
                : RefreshIndicator(
                    onRefresh: _refreshData,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(AppConstants.spacingM),
                      itemCount: _visitHistory.length,
                      itemBuilder: (context, index) {
                        return _buildHistoryCard(_visitHistory[index]);
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> visit) {
    final isRejected = visit['status'] == 'Rejected';
    final statusColor = isRejected ? AppTheme.error : AppTheme.success;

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
                  backgroundColor: statusColor.withOpacity(0.2),
                  child: Text(
                    visit['visitorName'][0],
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spacingM),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visit['visitorName'],
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        visit['date'],
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                  child: Text(
                    visit['status'],
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: AppConstants.spacingL),
            Row(
              children: [
                Expanded(
                  child: _buildInfoItem(Icons.description, visit['purpose']),
                ),
                if (!isRejected)
                  Expanded(
                    child: _buildInfoItem(Icons.timer, visit['duration']),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppTheme.mediumGray),
        const SizedBox(width: AppConstants.spacingXS),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Future<void> _refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() {});
  }
}
