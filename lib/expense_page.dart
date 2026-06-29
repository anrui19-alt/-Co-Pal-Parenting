import 'package:flutter/material.dart';

import 'main.dart';

class ExpensePage extends StatelessWidget {
  const ExpensePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: const [
        SectionHeader(
          title: 'Shared expenses',
          subtitle:
              'Track school, medical, sport and activity costs in AUD with receipts and split rules that both parents can review calmly.',
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _SummaryCard(),
              SizedBox(height: 14),
              InsightCard(
                icon: Icons.medical_services_outlined,
                title: 'Dental check-up - AUD 186.00',
                body:
                    'Receipt attached. Split 50/50. Awaiting co-parent confirmation.',
                accent: Color(0xFF0F5B6E),
              ),
              SizedBox(height: 12),
              InsightCard(
                icon: Icons.checkroom_outlined,
                title: 'School uniform - AUD 92.40',
                body:
                    'Approved by both parents. Marked as confirmed and stored for monthly report.',
                accent: Color(0xFF2F7D59),
              ),
              SizedBox(height: 12),
              InsightCard(
                icon: Icons.sports_basketball_outlined,
                title: 'Basketball term fee - AUD 240.00',
                body:
                    'Proposed split 70/30. Needs one parent response before due date.',
                accent: Color(0xFFB25B4B),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'June family costs',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _Metric(label: 'Tracked', value: 'AUD 518'),
                ),
                Expanded(
                  child: _Metric(label: 'Approved', value: 'AUD 92'),
                ),
                Expanded(
                  child: _Metric(label: 'Pending', value: '2'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Color(0xFF0F5B6E),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Color(0xFF667679))),
      ],
    );
  }
}
