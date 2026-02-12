import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        children: [
          // Emergency Contact Card
          Card(
            color: AppTheme.error.withOpacity(0.1),
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.emergency, color: AppTheme.error),
                      const SizedBox(width: AppConstants.spacingS),
                      Text(
                        'Emergency Contact',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppTheme.error,
                            ),
                      ),
                    ],
                  ),
                  const Divider(),
                  _buildContactRow(Icons.phone, 'Police', '100'),
                  _buildContactRow(Icons.local_hospital, 'Ambulance', '102'),
                  _buildContactRow(Icons.fire_extinguisher, 'Fire', '101'),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppConstants.spacingL),

          // Support Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Contact Support',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Divider(),
                  ListTile(
                    leading:
                        const Icon(Icons.email, color: AppTheme.primaryGreen),
                    title: const Text('Email'),
                    subtitle: const Text('support@gatekeep.com'),
                    contentPadding: EdgeInsets.zero,
                    onTap: () {
                      // TODO: Open email app
                    },
                  ),
                  ListTile(
                    leading:
                        const Icon(Icons.phone, color: AppTheme.primaryGreen),
                    title: const Text('Phone'),
                    subtitle: const Text('+91 1800-123-4567'),
                    contentPadding: EdgeInsets.zero,
                    onTap: () {
                      // TODO: Open dialer
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppConstants.spacingL),

          // FAQs
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Frequently Asked Questions',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Divider(),
                  _buildFAQItem(
                    context,
                    'How do I add a new visitor?',
                    'Tap on "New Entry" button on the guard dashboard, fill in visitor details, and submit.',
                  ),
                  _buildFAQItem(
                    context,
                    'How do residents approve visitors?',
                    'Residents receive notifications for pending approvals and can approve/reject from their dashboard.',
                  ),
                  _buildFAQItem(
                    context,
                    'Can I see visitor history?',
                    'Yes, tap on "History" from your dashboard to view all past visitors.',
                  ),
                  _buildFAQItem(
                    context,
                    'How do I reset my password?',
                    'Currently using OTP-based login. No password required.',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppConstants.spacingL),

          // App Info
          Center(
            child: Column(
              children: [
                Text(
                  AppConstants.appName,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: AppConstants.spacingXS),
                Text(
                  'Version ${AppConstants.appVersion}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String label, String number) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingS),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppTheme.error),
          const SizedBox(width: AppConstants.spacingS),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          Text(
            number,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.error,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItem(BuildContext context, String question, String answer) {
    return ExpansionTile(
      title: Text(
        question,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Text(
            answer,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
          ),
        ),
      ],
    );
  }
}
