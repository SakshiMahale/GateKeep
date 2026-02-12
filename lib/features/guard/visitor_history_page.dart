import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';

class VisitorHistoryPage extends StatefulWidget {
  const VisitorHistoryPage({super.key});

  @override
  State<VisitorHistoryPage> createState() => _VisitorHistoryPageState();
}

class _VisitorHistoryPageState extends State<VisitorHistoryPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Today', 'This Week', 'This Month'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visitor History'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.white,
          unselectedLabelColor: AppTheme.white.withOpacity(0.7),
          indicatorColor: AppTheme.white,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Checked In'),
            Tab(text: 'Checked Out'),
            Tab(text: 'Rejected'),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildSearchAndFilter(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildVisitorList('all'),
                _buildVisitorList('checked_in'),
                _buildVisitorList('checked_out'),
                _buildVisitorList('rejected'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingM),
      color: AppTheme.offWhite,
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search by name, phone, or flat...',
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
          const SizedBox(height: AppConstants.spacingS),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = filter == _selectedFilter;
                return Padding(
                  padding: const EdgeInsets.only(right: AppConstants.spacingS),
                  child: FilterChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                    backgroundColor: AppTheme.white,
                    selectedColor: AppTheme.primaryGreen,
                    labelStyle: TextStyle(
                      color: isSelected ? AppTheme.white : AppTheme.textPrimary,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVisitorList(String status) {
    // TODO: Fetch from Firebase based on status and search
    final visitors = _getFilteredVisitors(status);

    if (visitors.isEmpty) {
      return const EmptyState(
        icon: Icons.history,
        title: 'No History',
        message: 'No visitors found for this filter',
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshData,
      child: ListView.builder(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        itemCount: visitors.length,
        itemBuilder: (context, index) {
          return _buildHistoryCard(visitors[index]);
        },
      ),
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> visitor) {
    Color statusColor;
    IconData statusIcon;

    switch (visitor['status']) {
      case 'checked_out':
        statusColor = AppTheme.success;
        statusIcon = Icons.check_circle;
        break;
      case 'checked_in':
        statusColor = AppTheme.info;
        statusIcon = Icons.login;
        break;
      case 'rejected':
        statusColor = AppTheme.error;
        statusIcon = Icons.cancel;
        break;
      default:
        statusColor = AppTheme.warning;
        statusIcon = Icons.pending;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      child: InkWell(
        onTap: () => _showVisitorDetails(visitor),
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: statusColor.withOpacity(0.2),
                    child: Icon(statusIcon, color: statusColor, size: 20),
                  ),
                  const SizedBox(width: AppConstants.spacingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          visitor['name'],
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          visitor['phone'],
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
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
                      visitor['statusText'],
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 11,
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
                    child:
                        _buildInfoChip(Icons.home, 'Flat ${visitor['flat']}'),
                  ),
                  const SizedBox(width: AppConstants.spacingS),
                  Expanded(
                    child: _buildInfoChip(Icons.access_time, visitor['time']),
                  ),
                ],
              ),
              if (visitor['purpose'] != null) ...[
                const SizedBox(height: AppConstants.spacingS),
                _buildInfoChip(Icons.description, visitor['purpose']),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingS,
        vertical: AppConstants.spacingXS,
      ),
      decoration: BoxDecoration(
        color: AppTheme.lightGray,
        borderRadius: BorderRadius.circular(AppConstants.radiusS),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppTheme.mediumGray),
          const SizedBox(width: AppConstants.spacingXS),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  void _showVisitorDetails(Map<String, dynamic> visitor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppTheme.mediumGray,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingL),
                    Text(
                      'Visitor Details',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: AppConstants.spacingL),
                    _buildDetailRow('Name', visitor['name']),
                    _buildDetailRow('Phone', visitor['phone']),
                    _buildDetailRow('Flat', visitor['flat']),
                    _buildDetailRow('Purpose', visitor['purpose'] ?? 'N/A'),
                    _buildDetailRow('Status', visitor['statusText']),
                    _buildDetailRow('Time', visitor['time']),
                    if (visitor['checkinTime'] != null)
                      _buildDetailRow('Check-in', visitor['checkinTime']),
                    if (visitor['checkoutTime'] != null)
                      _buildDetailRow('Check-out', visitor['checkoutTime']),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.spacingM),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredVisitors(String status) {
    // TODO: Replace with actual Firebase data
    final allVisitors = [
      {
        'id': '1',
        'name': 'John Doe',
        'phone': '9876543210',
        'flat': 'A-101',
        'purpose': 'Delivery',
        'time': 'Today, 10:30 AM',
        'status': 'checked_out',
        'statusText': 'Checked Out',
        'checkinTime': '10:30 AM',
        'checkoutTime': '11:45 AM',
      },
      {
        'id': '2',
        'name': 'Jane Smith',
        'phone': '9876543211',
        'flat': 'B-205',
        'purpose': 'Personal Visit',
        'time': 'Today, 11:15 AM',
        'status': 'checked_in',
        'statusText': 'Inside',
        'checkinTime': '11:15 AM',
      },
      {
        'id': '3',
        'name': 'Mike Johnson',
        'phone': '9876543212',
        'flat': 'C-304',
        'purpose': 'Maintenance',
        'time': 'Yesterday, 3:00 PM',
        'status': 'rejected',
        'statusText': 'Rejected',
      },
    ];

    List<Map<String, dynamic>> filtered = allVisitors;

    // Filter by status
    if (status != 'all') {
      filtered = filtered.where((v) => v['status'] == status).toList();
    }

    // Filter by search
    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered.where((v) {
        return v['name'].toLowerCase().contains(query) ||
            v['phone'].contains(query) ||
            v['flat'].toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }

  Future<void> _refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() {});
  }
}
