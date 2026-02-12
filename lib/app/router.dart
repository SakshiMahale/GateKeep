import 'package:flutter/material.dart';
import '../features/auth/splash_screen.dart';
import '../features/auth/login_page.dart';
import '../features/auth/otp_page.dart';
import '../features/auth/role_routing_page.dart';
import '../features/guard/guard_dashboard.dart';
import '../features/guard/new_visitor_page.dart';
import '../features/guard/pending_approval_page.dart';
import '../features/guard/visitor_checkin_page.dart';
import '../features/guard/visitor_checkout_page.dart';
import '../features/guard/visitor_history_page.dart';
import '../features/resident/resident_dashboard.dart';
import '../features/resident/approval_page.dart';
import '../features/resident/expected_visitors_page.dart';
import '../features/resident/resident_history_page.dart';
import '../features/admin/admin_dashboard.dart';
import '../features/admin/user_management_page.dart';
import '../features/admin/flat_management_page.dart';
import '../features/admin/visitor_logs_page.dart';
import '../features/common/profile_page.dart';
import '../features/common/settings_page.dart';
import '../features/common/help_page.dart';

class AppRouter {
  // Route names
  static const String splash = '/';  // UNCOMMENTED
  static const String login = '/login';
  static const String otp = '/otp';
  static const String roleRouting = '/role-routing';

  // Guard routes
  static const String guardDashboard = '/guard/dashboard';  // UNCOMMENTED
  static const String newVisitor = '/guard/new-visitor';
  static const String pendingApproval = '/guard/pending-approval';
  static const String visitorCheckin = '/guard/checkin';
  static const String visitorCheckout = '/guard/checkout';
  static const String visitorHistory = '/guard/history';

  // Resident routes
  static const String residentDashboard = '/resident/dashboard';
  static const String visitorApproval = '/resident/approval';
  static const String expectedVisitors = '/resident/expected-visitors';
  static const String residentHistory = '/resident/history';

  // Admin routes
  static const String adminDashboard = '/admin/dashboard';
  static const String userManagement = '/admin/users';
  static const String flatManagement = '/admin/flats';
  static const String visitorLogs = '/admin/logs';

  // Common routes
  static const String profile = '/profile';
  static const String settingsRoute = '/settings';
  static const String help = '/help';

  // Initial route - SKIP LOGIN, GO DIRECTLY TO GUARD DASHBOARD
  static const String initialRoute = guardDashboard;

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
    // Auth routes
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case otp:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null) {
          return MaterialPageRoute(builder: (_) => const LoginPage());
        }
        return MaterialPageRoute(builder: (_) => OTPPage(arguments: args));
      case roleRouting:
        return MaterialPageRoute(builder: (_) => const RoleRoutingPage());

    // Guard routes
      case guardDashboard:
        return MaterialPageRoute(builder: (_) => const GuardDashboard());
      case newVisitor:
        return MaterialPageRoute(builder: (_) => const NewVisitorPage());
      case pendingApproval:
        return MaterialPageRoute(builder: (_) => const PendingApprovalPage());
      case visitorCheckin:
        return MaterialPageRoute(builder: (_) => const VisitorCheckinPage());
      case visitorCheckout:
        return MaterialPageRoute(builder: (_) => const VisitorCheckoutPage());
      case visitorHistory:
        return MaterialPageRoute(builder: (_) => const VisitorHistoryPage());

    // Resident routes
      case residentDashboard:
        return MaterialPageRoute(builder: (_) => const ResidentDashboard());
      case visitorApproval:
        return MaterialPageRoute(builder: (_) => const ApprovalPage());
      case expectedVisitors:
        return MaterialPageRoute(builder: (_) => const ExpectedVisitorsPage());
      case residentHistory:
        return MaterialPageRoute(builder: (_) => const ResidentHistoryPage());

    // Admin routes
      case adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboard());
      case userManagement:
        return MaterialPageRoute(builder: (_) => const UserManagementPage());
      case flatManagement:
        return MaterialPageRoute(builder: (_) => const FlatManagementPage());
      case visitorLogs:
        return MaterialPageRoute(builder: (_) => const VisitorLogsPage());

    // Common routes
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage());
      case settingsRoute:
        return MaterialPageRoute(builder: (_) => const SettingsPage());
      case help:
        return MaterialPageRoute(builder: (_) => const HelpPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}