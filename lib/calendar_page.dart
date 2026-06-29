import 'package:flutter/material.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  static const items = [
    _CalendarItem(
      'Parent-teacher interview',
      'Wed 12 Jun, 4:00 PM',
      'Mia',
      'Added by you',
      'School meeting with Year 7 coordinator. Bring wellbeing notes and learning plan.',
      'Unread',
      true,
      Icons.school_outlined,
    ),
    _CalendarItem(
      'Soccer training',
      'Fri 14 Jun, 5:30 PM',
      'Ethan',
      'Added by Alex',
      'Training at the local oval. Please confirm pick-up after work.',
      'Seen',
      false,
      Icons.sports_soccer_outlined,
    ),
    _CalendarItem(
      'Changeover',
      'Sun 16 Jun, 6:00 PM',
      'Both children',
      'Shared routine',
      'Neutral handover at the library entrance. Pack school uniforms and medication.',
      'Read by both',
      false,
      Icons.swap_horiz_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final unreadCount = items.where((item) => item.unread).length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const _Header(
          title: 'Shared calendar',
          subtitle:
              'Track child-related plans and whether each update has been read.',
        ),
        const SizedBox(height: 14),
        _Notice(
          icon: Icons.mark_email_unread_outlined,
          text: unreadCount == 0
              ? 'All schedule updates have been read.'
              : '$unreadCount schedule update is awaiting read confirmation.',
        ),
        const SizedBox(height: 14),
        for (final item in items) ...[
          _CalendarCard(item: item),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _CalendarCard extends StatelessWidget {
  const _CalendarCard({required this.item});
  final _CalendarItem item;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final statusColor = item.unread
        ? const Color(0xFFC2410C)
        : const Color(0xFF047857);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: item.unread
              ? statusColor.withValues(alpha: 0.35)
              : scheme.outlineVariant,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _IconTile(icon: item.icon, active: item.unread),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.time,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              _ReadChip(
                label: item.readLabel,
                color: statusColor,
                unread: item.unread,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(item.details),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _MetaChip(icon: Icons.child_care_outlined, label: item.child),
              _MetaChip(icon: Icons.person_outline, label: item.owner),
            ],
          ),
        ],
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: scheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon, required this.active});
  final IconData icon;
  final bool active;
  @override
  Widget build(BuildContext context) => Container(
    width: 42,
    height: 42,
    decoration: BoxDecoration(
      color: active
          ? const Color(0xFFFFEDD5)
          : Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(
      icon,
      color: active
          ? const Color(0xFFC2410C)
          : Theme.of(context).colorScheme.onSurfaceVariant,
    ),
  );
}

class _ReadChip extends StatelessWidget {
  const _ReadChip({
    required this.label,
    required this.color,
    required this.unread,
  });
  final String label;
  final Color color;
  final bool unread;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          unread ? Icons.circle : Icons.done_all,
          size: unread ? 8 : 16,
          color: color,
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [Icon(icon, size: 15), const SizedBox(width: 6), Text(label)],
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 6),
      Text(
        subtitle,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}

class _CalendarItem {
  const _CalendarItem(
    this.title,
    this.time,
    this.child,
    this.owner,
    this.details,
    this.readLabel,
    this.unread,
    this.icon,
  );
  final String title;
  final String time;
  final String child;
  final String owner;
  final String details;
  final String readLabel;
  final bool unread;
  final IconData icon;
}
