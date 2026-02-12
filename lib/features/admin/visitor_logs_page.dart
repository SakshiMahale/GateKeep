import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';

class VisitorLogsPage extends StatefulWidget {
  const VisitorLogsPage({super.key});

  @override
  State<VisitorLogsPage> createState() => _VisitorLogsPageState();
}

class _VisitorLogsPageState extends State<VisitorLogsPage> {
  final TextEditingController _searchController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visitor Logs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: _exportLogs,
            tooltip: 'Export Logs',
          ),
        ],
      ),
      body: Column(
        children: [
          // Filters
          Container(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            color: AppTheme.offWhite,
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    hintText: 'Search by visitor, flat, or guard...',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (value) => setState(() {}),
                ),
                const SizedBox(height: AppConstants.spacingM),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _selectDateRange,
                        icon: const Icon(Icons.calendar_today),
                        label: Text(
                          _startDate == null
                              ? 'Select Date Range'
                              : '${_formatDate(_startDate!)} - ${_formatDate(_endDate!)}',
                        ),
                      ),
                    ),
                    if (_startDate != null) ...[
                      const SizedBox(width: AppConstants.spacingS),
                      IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _startDate = null;
                            _endDate = null;
                          });
                        },
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),

          // Logs List
          Expanded(
            child: _buildLogsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLogsList() {
    // TODO: Fetch from Firebase
    final logs = _getMockLogs();

    if (logs.isEmpty) {
      return const EmptyState(
        icon: Icons.list_alt,
        title: 'No Visitor Logs',
        message: 'Visitor activity logs will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.spacingM),
      itemCount: logs.length,
      itemBuilder: (context, index) {
        return _buildLogCard(logs[index]);
      },
    );
  }

  Widget _buildLogCard(Map<String, dynamic> log) {
    Color statusColor;
    switch (log['status']) {
      case 'checked_out':
        statusColor = AppTheme.success;
        break;
      case 'checked_in':
        statusColor = AppTheme.info;
        break;
      case 'rejected':
        statusColor = AppTheme.error;
        break;
      default:
        statusColor = AppTheme.warning;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: statusColor.withOpacity(0.2),
          child: Text(
            log['visitorName'][0],
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(log['visitorName']),
        subtitle: Text('Flat ${log['flat']} • ${log['date']}'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingS,
            vertical: AppConstants.spacingXS,
          ),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusS),
          ),
          child: Text(
            log['statusText'],
            style: TextStyle(
              color: statusColor,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow('Phone', log['visitorPhone']),
                _buildDetailRow('Purpose', log['purpose']),
                _buildDetailRow('Guard', log['guardName']),
                if (log['residentName'] != null)
                  _buildDetailRow('Resident', log['residentName']),
                if (log['checkinTime'] != null)
                  _buildDetailRow('Check-in', log['checkinTime']),
                if (log['checkoutTime'] != null)
                  _buildDetailRow('Check-out', log['checkoutTime']),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.spacingS),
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

  Future<void> _selectDateRange() async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2023),
      lastDate: DateTime.now(),
      initialDateRange: _startDate != null && _endDate != null
          ? DateTimeRange(start: _startDate!, end: _endDate!)
          : null,
    );

    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }

  void _exportLogs() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Export feature coming soon'),
        backgroundColor: AppTheme.info,
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  List<Map<String, dynamic>> _getMockLogs() {
    return [
      {
        'id': '1',
        'visitorName': 'John Doe',
        'visitorPhone': '9876543210',
        'flat': 'A-101',
        'purpose': 'Delivery',
        'guardName': 'Ramesh Kumar',
        'residentName': 'Amit Sharma',
        'date': 'Today, 10:30 AM',
        'checkinTime': '10:30 AM',
        'checkoutTime': '11:45 AM',
        'status': 'checked_out',
        'statusText': 'Completed',
      },
      {
        'id': '2',
        'visitorName': 'Jane Smith',
        'visitorPhone': '9876543211',
        'flat': 'B-205',
        'purpose': 'Personal Visit',
        'guardName': 'Suresh Singh',
        'residentName': 'Priya Patel',
        'date': 'Today, 11:15 AM',
        'checkinTime': '11:15 AM',
        'checkoutTime': null,
        'status': 'checked_in',
        'statusText': 'Inside',
      },
    ];
  }
}
