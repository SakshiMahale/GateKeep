import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../app/router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/stats_card.dart';

import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../models/user_model.dart';

class GuardDashboard extends StatefulWidget {
  const GuardDashboard({super.key});

  @override
  State<GuardDashboard> createState() => _GuardDashboardState();
}

class _GuardDashboardState extends State<GuardDashboard> {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();

  int _currentIndex = 0;

  int _pendingCount = 0;
  int _approvedToday = 0;
  int _currentlyInside = 0;

  UserModel? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadStatistics();
  }

  // ================= LOAD USER =================
  Future<void> _loadUserData() async {
    final user = _authService.currentUser;
    if (user != null) {
      final userData = await _authService.getUserData(user.uid);
      if (mounted) {
        setState(() {
          _currentUser = userData;
        });
      }
    }
  }

  // ================= LOAD STATS =================
  Future<void> _loadStatistics() async {
    try {
      final pending = await _firestoreService.getPendingCount();
      final todayCount = await _firestoreService.getTodayVisitCount();
      final insideCount = await _firestoreService.getCurrentlyInsideCount();

      if (mounted) {
        setState(() {
          _pendingCount = pending;
          _approvedToday = todayCount;
          _currentlyInside = insideCount;
        });
      }
    } catch (e) {
      debugPrint('Error loading statistics: $e');
    }
  }

  // ================= REFRESH =================
  Future<void> _refreshData() async {
    await _loadStatistics();
    await _loadUserData();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guard Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, AppRouter.profile),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildWelcomeSection(),
                const SizedBox(height: AppConstants.spacingL),
                _buildStatsSection(),
                const SizedBox(height: AppConstants.spacingL),
                _buildQuickActions(),
                const SizedBox(height: AppConstants.spacingL),
                _buildRecentVisitors(),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, AppRouter.newVisitor),
        backgroundColor: AppTheme.primaryGreen,
        icon: const Icon(Icons.add),
        label: const Text('New Entry'),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // ================= WELCOME =================
  Widget _buildWelcomeSection() {
    return Card(
      color: AppTheme.primaryGreen,
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              decoration: BoxDecoration(
                color: AppTheme.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.security,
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
                    'Welcome, ${_currentUser?.name ?? "Guard"}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppTheme.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: AppConstants.spacingXS),
                  Text(
                    'Today\'s Date: ${_formatDate(DateTime.now())}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.white.withOpacity(0.9),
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

  // ================= STATS =================
  Widget _buildStatsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Overview', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppConstants.spacingM),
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
              value: _pendingCount.toString(),
              icon: Icons.pending_actions,
              color: AppTheme.warning,
              onTap: () =>
                  Navigator.pushNamed(context, AppRouter.pendingApproval),
            ),
            StatsCard(
              title: 'Approved Today',
              value: _approvedToday.toString(),
              icon: Icons.check_circle,
              color: AppTheme.success,
            ),
            StatsCard(
              title: 'Currently Inside',
              value: _currentlyInside.toString(),
              icon: Icons.people,
              color: AppTheme.info,
              onTap: () =>
                  Navigator.pushNamed(context, AppRouter.visitorCheckout),
            ),
            StatsCard(
              title: 'Total Visits',
              value: (_approvedToday + _pendingCount).toString(),
              icon: Icons.history,
              color: AppTheme.accentBurgundy,
              onTap: () =>
                  Navigator.pushNamed(context, AppRouter.visitorHistory),
            ),
          ],
        ),
      ],
    );
  }

  // ================= QUICK ACTIONS =================
  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Actions', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppConstants.spacingM),
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                icon: Icons.check_circle_outline,
                label: 'Check-In',
                color: AppTheme.success,
                onTap: () =>
                    Navigator.pushNamed(context, AppRouter.visitorCheckin),
              ),
            ),
            const SizedBox(width: AppConstants.spacingM),
            Expanded(
              child: _buildActionButton(
                icon: Icons.exit_to_app,
                label: 'Check-Out',
                color: AppTheme.error,
                onTap: () =>
                    Navigator.pushNamed(context, AppRouter.visitorCheckout),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Column(
            children: [
              Icon(icon, size: AppConstants.iconXL, color: color),
              const SizedBox(height: AppConstants.spacingS),
              Text(label, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }

  // ================= RECENT (placeholder) =================
  Widget _buildRecentVisitors() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent Visitors',
                style: Theme.of(context).textTheme.headlineSmall),
            TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRouter.visitorHistory),
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spacingM),
        const Text(
          'Recent visitors list will be loaded from Firebase',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  // ================= BOTTOM NAV =================
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
        if (index == 1) {
          Navigator.pushNamed(context, AppRouter.visitorHistory);
        } else if (index == 2) {
          Navigator.pushNamed(context, AppRouter.profile);
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
