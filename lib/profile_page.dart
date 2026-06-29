import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'delete_account_page.dart';
import 'privacy_policy_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.userEmail,
    required this.onSignOut,
    required this.onAccountDeleted,
  });

  final String userEmail;
  final VoidCallback onSignOut;
  final VoidCallback onAccountDeleted;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: const Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Parent profile',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        userEmail.isEmpty ? 'demo@co-pal.app' : userEmail,
                        style: const TextStyle(color: Color(0xFF667679)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        _ProfileTile(
          icon: Icons.group_add_outlined,
          title: 'Co-parent invite',
          subtitle: 'Invite code: COPAL-DEMO',
          onTap: () {
            Clipboard.setData(const ClipboardData(text: 'COPAL-DEMO'));
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Invite code copied: COPAL-DEMO'),
              ),
            );
          },
        ),
        _ProfileTile(
          icon: Icons.privacy_tip_outlined,
          title: 'Privacy Policy',
          subtitle: 'View data collection and deletion rules.',
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const PrivacyPolicyPage()),
            );
          },
        ),
        _ProfileTile(
          icon: Icons.logout,
          title: 'Log out',
          subtitle: 'Return to sign in.',
          onTap: onSignOut,
        ),
        const SizedBox(height: 10),
        _ProfileTile(
          icon: Icons.delete_outline,
          title: 'Delete account',
          subtitle: 'Deactivate this account and request deletion.',
          destructive: true,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    DeleteAccountPage(onAccountDeleted: onAccountDeleted),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = destructive
        ? const Color(0xFFB91C1C)
        : Theme.of(context).colorScheme.primary;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: destructive ? color : null,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
