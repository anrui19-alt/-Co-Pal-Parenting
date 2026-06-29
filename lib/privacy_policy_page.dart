import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: const [
          _PolicyHeader(),
          _PolicySection(
            title: 'What Co-Pal stores',
            body:
                'Co-Pal may store account details, family group membership, child profile details, calendar records, expense records, receipt attachments, chat messages and export history.',
          ),
          _PolicySection(
            title: 'Why this data is used',
            body:
                'This information is used to help co-parents manage shared parenting responsibilities, keep reliable records and generate exports for personal, mediation or professional review.',
          ),
          _PolicySection(
            title: 'Shared records',
            body:
                'Calendar entries, expenses and chat messages may be visible to both parents in the same family group. Chat messages are preserved once sent and cannot be edited, recalled or deleted by the sender.',
          ),
          _PolicySection(
            title: 'Account deletion',
            body:
                'A user can request account deletion inside the app. Because Co-Pal contains shared records, deleting one account does not silently delete shared evidence for the other co-parent. Personal profile details may be removed or anonymised while shared records are retained according to the stated retention policy.',
          ),
          _PolicySection(
            title: 'Not legal advice',
            body:
                'Co-Pal is not a law firm and does not provide legal advice. Users should speak with a qualified professional for legal questions.',
          ),
          _PolicySection(
            title: 'Contact',
            body: 'For privacy or deletion requests, contact rui@artisantechnologies.com.au.',
          ),
        ],
      ),
    );
  }
}

class _PolicyHeader extends StatelessWidget {
  const _PolicyHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Co-Pal Australia',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Last updated: 16 June 2026.',
            style: TextStyle(color: Color(0xFF667679), height: 1.35),
          ),
        ],
      ),
    );
  }
}

class _PolicySection extends StatelessWidget {
  const _PolicySection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(body, style: const TextStyle(height: 1.4)),
          ],
        ),
      ),
    );
  }
}
