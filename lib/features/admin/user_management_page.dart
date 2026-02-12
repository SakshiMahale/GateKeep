import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';

class UserManagementPage extends StatefulWidget {
  const UserManagementPage({super.key});

  @override
  State<UserManagementPage> createState() => _UserManagementPageState();
}

class _UserManagementPageState extends State<UserManagementPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.white,
          unselectedLabelColor: AppTheme.white.withOpacity(0.7),
          indicatorColor: AppTheme.white,
          tabs: const [
            Tab(text: 'Guards'),
            Tab(text: 'Residents'),
            Tab(text: 'Admins'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildUserList('guard'),
          _buildUserList('resident'),
          _buildUserList('admin'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddUserDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add User'),
        backgroundColor: AppTheme.primaryGreen,
      ),
    );
  }

  Widget _buildUserList(String role) {
    // TODO: Fetch from Firebase
    final users = _getMockUsers(role);

    if (users.isEmpty) {
      return EmptyState(
        icon: Icons.people,
        title: 'No ${role}s',
        message: 'Add your first $role to get started',
        actionText: 'Add User',
        onAction: _showAddUserDialog,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.spacingM),
      itemCount: users.length,
      itemBuilder: (context, index) {
        return _buildUserCard(users[index]);
      },
    );
  }

  Widget _buildUserCard(Map<String, dynamic> user) {
    final isActive = user['isActive'] as bool;

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isActive
              ? AppTheme.success.withOpacity(0.2)
              : AppTheme.mediumGray.withOpacity(0.2),
          child: Text(
            user['name'][0],
            style: TextStyle(
              color: isActive ? AppTheme.success : AppTheme.mediumGray,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(user['name']),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user['phone']),
            if (user['flat'] != null)
              Text('Flat ${user['flat']}',
                  style: const TextStyle(fontSize: 12)),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(
              child: Row(
                children: const [
                  Icon(Icons.edit, size: 18),
                  SizedBox(width: 8),
                  Text('Edit'),
                ],
              ),
              onTap: () {},
            ),
            PopupMenuItem(
              child: Row(
                children: [
                  Icon(
                    isActive ? Icons.block : Icons.check_circle,
                    size: 18,
                    color: isActive ? AppTheme.error : AppTheme.success,
                  ),
                  const SizedBox(width: 8),
                  Text(isActive ? 'Deactivate' : 'Activate'),
                ],
              ),
              onTap: () {},
            ),
            const PopupMenuItem(
              child: Row(
                children: [
                  Icon(Icons.delete, size: 18, color: AppTheme.error),
                  SizedBox(width: 8),
                  Text('Delete', style: TextStyle(color: AppTheme.error)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddUserDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: AppConstants.spacingM),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Role',
                prefixIcon: Icon(Icons.badge),
              ),
              items: const [
                DropdownMenuItem(value: 'guard', child: Text('Guard')),
                DropdownMenuItem(value: 'resident', child: Text('Resident')),
                DropdownMenuItem(value: 'admin', child: Text('Admin')),
              ],
              onChanged: (value) {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('User added successfully'),
                  backgroundColor: AppTheme.success,
                ),
              );
            },
            child: const Text('Add User'),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getMockUsers(String role) {
    if (role == 'guard') {
      return [
        {
          'name': 'Ramesh Kumar',
          'phone': '9876543210',
          'isActive': true,
          'flat': null
        },
        {
          'name': 'Suresh Singh',
          'phone': '9876543211',
          'isActive': true,
          'flat': null
        },
      ];
    } else if (role == 'resident') {
      return [
        {
          'name': 'John Doe',
          'phone': '9876543212',
          'isActive': true,
          'flat': 'A-101'
        },
        {
          'name': 'Jane Smith',
          'phone': '9876543213',
          'isActive': true,
          'flat': 'B-205'
        },
      ];
    }
    return [
      {
        'name': 'Admin User',
        'phone': '9876543214',
        'isActive': true,
        'flat': null
      },
    ];
  }
}
