import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../settings_items.dart';

/// Support section of settings (Help & Support only)
class SupportSection extends StatelessWidget {
  const SupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SettingsNavItem(
          icon: Icons.help_outline,
          title: 'Help & Support',
          iconColor: Colors.cyan,
          onTap: () => _handleHelpSupport(context),
        ),
      ],
    );
  }

  Future<void> _handleHelpSupport(BuildContext context) async {
    // Configure your support email here
    const supportEmail = 'support@todoapp.com';
    const subject = 'Help & Support Request - Todo App';
    const body = 'Please describe your issue:\n\n\n---\nApp Version: 1.0.0';

    final uri = Uri(
      scheme: 'mailto',
      path: supportEmail,
      query: _encodeQueryParameters({
        'subject': subject,
        'body': body,
      }),
    );

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        // Fallback: show snackbar if email client not available
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open email client. Please email support@todoapp.com'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open email client'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }
}