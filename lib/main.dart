import 'package:flutter/material.dart';

import 'auth_page.dart';
import 'calendar_page.dart';
import 'chat_page.dart';
import 'expense_page.dart';
import 'growth_page.dart';
import 'privacy_policy_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const CoParentingApp());
}

class CoParentingApp extends StatelessWidget {
  const CoParentingApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF0F5B6E);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Co-Pal',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
          primary: seed,
          secondary: const Color(0xFF1FA7A8),
          surface: const Color(0xFFF7FBFA),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F7F6),
        fontFamily: 'Roboto',
        cardTheme: CardThemeData(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE0E8E7)),
          ),
        ),
      ),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _signedIn = false;
  String _email = '';

  void _handleSignedIn(String email) {
    setState(() {
      _signedIn = true;
      _email = email.trim();
    });
  }

  void _handleSignedOut() {
    setState(() {
      _signedIn = false;
      _email = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_signedIn) {
      return AuthPage(onSignedIn: _handleSignedIn);
    }

    return MainNavigationPage(
      userEmail: _email,
      onSignOut: _handleSignedOut,
      onAccountDeleted: _handleSignedOut,
    );
  }
}

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({
    super.key,
    required this.userEmail,
    required this.onSignOut,
    required this.onAccountDeleted,
  });

  final String userEmail;
  final VoidCallback onSignOut;
  final VoidCallback onAccountDeleted;

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const GrowthPage(),
      const CalendarPage(),
      const ExpensePage(),
      const ChatPage(),
      ProfilePage(
        userEmail: widget.userEmail,
        onSignOut: widget.onSignOut,
        onAccountDeleted: widget.onAccountDeleted,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F7F6),
        surfaceTintColor: Colors.transparent,
        titleSpacing: 20,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Co-Pal',
              style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0),
            ),
            Text(
              'A calm co-parenting workspace for Australian families',
              style: TextStyle(fontSize: 12, color: Color(0xFF5F6F72)),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.tonalIcon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const PrivacyPolicyPage(),
                  ),
                );
              },
              icon: const Icon(Icons.verified_user_outlined, size: 18),
              label: const Text('Privacy first'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: pages[_selectedIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Wellbeing',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_outlined),
            selectedIcon: Icon(Icons.event),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Expenses',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: const Color(0xFF102A2E),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF617174),
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class InsightCard extends StatelessWidget {
  const InsightCard({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.trailing,
    this.accent = const Color(0xFF0F5B6E),
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? trailing;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: accent),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF132F34),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    body,
                    style: const TextStyle(
                      height: 1.35,
                      color: Color(0xFF5C6B6E),
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 10), trailing!],
          ],
        ),
      ),
    );
  }
}
