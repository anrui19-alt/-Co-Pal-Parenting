import 'package:flutter/material.dart';

import 'main.dart';

class GrowthPage extends StatelessWidget {
  const GrowthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const SectionHeader(
          title: 'Teen wellbeing plan',
          subtitle:
              'Keep both parents aligned on school pressure, social media safety, vaping risks and emotional check-ins without turning every update into an argument.',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: const [
              _StatusPanel(),
              SizedBox(height: 14),
              InsightCard(
                icon: Icons.smoke_free_outlined,
                title: 'Anti-vaping conversation',
                body:
                    'A calm prompt helps parents agree on language before speaking with the teen: facts first, no blame, clear boundaries.',
                accent: Color(0xFFB25B4B),
              ),
              SizedBox(height: 12),
              InsightCard(
                icon: Icons.school_outlined,
                title: 'School stress check-in',
                body:
                    'Track assessment weeks, sleep changes and teacher notes so both homes respond consistently.',
                accent: Color(0xFF0F5B6E),
              ),
              SizedBox(height: 12),
              InsightCard(
                icon: Icons.phone_iphone_outlined,
                title: 'Social media boundaries',
                body:
                    'Create a shared screen-time plan for late-night phone use, privacy settings and respectful online behaviour.',
                accent: Color(0xFF6D63B8),
              ),
              SizedBox(height: 12),
              _LaunchFocusCard(),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusPanel extends StatelessWidget {
  const _StatusPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F5B6E), Color(0xFF1FA7A8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.family_restroom, color: Colors.white),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'This week: Year 9 transition and wellbeing rhythm',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.68,
              minHeight: 8,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            '3 shared actions agreed. 1 school note waiting for parent response.',
            style: TextStyle(color: Colors.white, height: 1.35),
          ),
        ],
      ),
    );
  }
}

class _LaunchFocusCard extends StatelessWidget {
  const _LaunchFocusCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Australian launch focus',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Position Co-Pal as a shared parenting workspace, not a normal chat app. Emphasise privacy, calm records and practical support for teen wellbeing.',
              style: TextStyle(height: 1.35, color: Color(0xFF5C6B6E)),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _Tag('Co-parenting'),
                _Tag('Teen wellbeing'),
                _Tag('Privacy first'),
                _Tag('Australia ready'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: const Color(0xFFEAF4F3),
      side: BorderSide.none,
      labelStyle: const TextStyle(color: Color(0xFF0F5B6E)),
    );
  }
}
