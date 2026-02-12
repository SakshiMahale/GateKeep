import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../app/theme.dart';
import '../../app/router.dart';
import '../../core/constants/app_constants.dart';
import '../../services/auth_service.dart';
import '../../models/user_model.dart';

class RoleRoutingPage extends StatefulWidget {
  const RoleRoutingPage({super.key});

  @override
  State<RoleRoutingPage> createState() => _RoleRoutingPageState();
}

class _RoleRoutingPageState extends State<RoleRoutingPage> {
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _checkUserRole();
  }

  Future<void> _checkUserRole() async {
    try {
      // 1️⃣ Get current Firebase user
      User? currentUser = _authService.currentUser;

      if (currentUser == null) {
        _navigateToLogin();
        return;
      }

      // 2️⃣ Fetch user data from Firestore
      UserModel? userData = await _authService.getUserData(currentUser.uid);

      if (userData == null) {
        _showErrorAndLogout(
          'User data not found. Please contact admin.',
        );
        return;
      }

      // 3️⃣ Check if user is active
      if (!userData.isActive) {
        _showErrorAndLogout(
          'Your account has been deactivated. Please contact admin.',
        );
        return;
      }

      // 4️⃣ Update last login timestamp
      await _authService.updateLastLogin();

      // 5️⃣ Decide route based on role
      String routeName;

      switch (userData.role) {
        case AppConstants.roleGuard:
          routeName = AppRouter.guardDashboard;
          break;

        case AppConstants.roleResident:
          routeName = AppRouter.residentDashboard;
          break;

        case AppConstants.roleAdmin:
          routeName = AppRouter.adminDashboard;
          break;

        default:
          _showErrorAndLogout(
            'Invalid user role. Please contact admin.',
          );
          return;
      }

      // 6️⃣ Navigate safely
      if (mounted) {
        Navigator.pushReplacementNamed(context, routeName);
      }
    } catch (e) {
      _showErrorAndLogout(
        'Error loading user data: ${e.toString()}',
      );
    }
  }

  void _navigateToLogin() {
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRouter.login);
    }
  }

  void _showErrorAndLogout(String message) {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          ElevatedButton(
            onPressed: () async {
              await _authService.signOut();
              if (mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouter.login,
                  (route) => false,
                );
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryGreen,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              width: 60,
              height: 60,
              child: CircularProgressIndicator(
                strokeWidth: 4,
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.white),
              ),
            ),
            const SizedBox(height: AppConstants.spacingL),
            Text(
              'Setting up your account...',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: AppTheme.white),
            ),
          ],
        ),
      ),
    );
  }
}
