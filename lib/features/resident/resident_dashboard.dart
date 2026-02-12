import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../app/router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/stats_card.dart';

class ResidentDashboard extends StatelessWidget {
  const ResidentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resident Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, AppRouter.profile),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Card
            Card(
              color: AppTheme.primaryGreen,
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingL),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppConstants.spacingM),
                      decoration: BoxDecoration(
                        color: AppTheme.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.home,
                        color: AppTheme.white,
                        size: AppConstants.iconXL,
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacingM),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome Home!',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: AppTheme.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: AppConstants.spacingXS),
                          Text(
                            'Flat A-101 • Wing A',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppTheme.white.withOpacity(0.9),
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppConstants.spacingL),

            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: AppConstants.spacingM),

            // Stats Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppConstants.spacingM,
              crossAxisSpacing: AppConstants.spacingM,
              childAspectRatio: 1.3,
              children: [
                StatsCard(
                  title: 'Pending Approvals',
                  value: '3',
                  icon: Icons.pending_actions,
                  color: AppTheme.warning,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.visitorApproval),
                ),
                StatsCard(
                  title: 'Expected Today',
                  value: '5',
                  icon: Icons.event,
                  color: AppTheme.info,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.expectedVisitors),
                ),
                StatsCard(
                  title: 'This Month',
                  value: '18',
                  icon: Icons.calendar_month,
                  color: AppTheme.success,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.residentHistory),
                ),
                StatsCard(
                  title: 'Total Visitors',
                  value: '124',
                  icon: Icons.people,
                  color: AppTheme.accentBurgundy,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.residentHistory),
                ),
              ],
            ),

            const SizedBox(height: AppConstants.spacingL),

            // Recent Activity
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Activity',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRouter.residentHistory),
                  child: const Text('View All'),
                ),
              ],
            ),

            const SizedBox(height: AppConstants.spacingM),

            // Recent visitors
            _buildRecentVisitor(
                'John Doe', 'Approved', AppTheme.success, '2 hrs ago'),
            _buildRecentVisitor(
                'Jane Smith', 'Pending', AppTheme.warning, '30 min ago'),
            _buildRecentVisitor(
                'Mike Wilson', 'Rejected', AppTheme.error, 'Yesterday'),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentVisitor(
      String name, String status, Color color, String time) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingS),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Text(
            name[0],
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(name),
        subtitle: Text(time),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingS,
            vertical: AppConstants.spacingXS,
          ),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusS),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
