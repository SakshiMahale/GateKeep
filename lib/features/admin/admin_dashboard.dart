import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../app/router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/stats_card.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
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
                        Icons.admin_panel_settings,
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
                            'Admin Control Panel',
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
                            'Manage system & users',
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
              'System Overview',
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
                  title: 'Total Users',
                  value: '45',
                  icon: Icons.people,
                  color: AppTheme.primaryGreen,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.userManagement),
                ),
                StatsCard(
                  title: 'Total Flats',
                  value: '80',
                  icon: Icons.apartment,
                  color: AppTheme.secondaryBlue,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.flatManagement),
                ),
                StatsCard(
                  title: 'Today\'s Visits',
                  value: '23',
                  icon: Icons.event,
                  color: AppTheme.info,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.visitorLogs),
                ),
                StatsCard(
                  title: 'Active Guards',
                  value: '4',
                  icon: Icons.security,
                  color: AppTheme.success,
                ),
                StatsCard(
                  title: 'This Month',
                  value: '456',
                  icon: Icons.calendar_month,
                  color: AppTheme.warning,
                ),
                StatsCard(
                  title: 'Pending',
                  value: '7',
                  icon: Icons.pending_actions,
                  color: AppTheme.accentBurgundy,
                ),
              ],
            ),

            const SizedBox(height: AppConstants.spacingL),

            // Quick Actions
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: AppConstants.spacingM),

            _buildActionCard(
              context,
              'User Management',
              'Manage guards, residents & admins',
              Icons.people,
              AppRouter.userManagement,
            ),
            _buildActionCard(
              context,
              'Flat Management',
              'Manage flats, wings & assignments',
              Icons.apartment,
              AppRouter.flatManagement,
            ),
            _buildActionCard(
              context,
              'Visitor Logs',
              'View complete visitor activity',
              Icons.list_alt,
              AppRouter.visitorLogs,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    String route,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(AppConstants.spacingS),
          decoration: BoxDecoration(
            color: AppTheme.primaryGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
          ),
          child: Icon(icon, color: AppTheme.primaryGreen),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
