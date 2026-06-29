import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  static const threads = [
    _MessageThread(
      'You',
      'School uniform for Monday',
      'I packed the winter jumper and sports shoes. Please confirm when you have seen this.',
      'Today, 7:35 PM',
      'Unread',
      true,
      true,
    ),
    _MessageThread(
      'Alex',
      'Dinner routine',
      'Thanks. I have read the note about no energy drinks this week and will keep the same boundary.',
      'Today, 6:10 PM',
      'Seen',
      false,
      false,
    ),
    _MessageThread(
      'You',
      'Calendar update',
      'I added Mia\'s parent-teacher interview to the shared calendar for Wednesday afternoon.',
      'Yesterday, 8:05 PM',
      'Read by both',
      false,
      true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final unreadCount = threads.where((thread) => thread.unread).length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const _Header(
          title: 'Messages',
          subtitle:
              'Keep child-focused communication clear, calm and traceable.',
        ),
        const SizedBox(height: 14),
        _Notice(
          text: unreadCount == 0
              ? 'No unread messages.'
              : '$unreadCount message is awaiting read confirmation.',
        ),
        const SizedBox(height: 14),
        for (final thread in threads) ...[
          _MessageCard(thread: thread),
          const SizedBox(height: 12),
        ],
        const _ComposerPreview(),
      ],
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.thread});
  final _MessageThread thread;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final statusColor = thread.unread
        ? const Color(0xFFBE123C)
        : const Color(0xFF047857);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: thread.alignedRight
            ? scheme.primaryContainer.withValues(alpha: 0.42)
            : scheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: thread.unread
              ? statusColor.withValues(alpha: 0.34)
              : scheme.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (thread.unread)
                Container(
                  width: 9,
                  height: 9,
                  margin: const EdgeInsets.only(top: 7, right: 8),
                  decoration: const BoxDecoration(
                    color: Color(0xFFBE123C),
                    shape: BoxShape.circle,
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      thread.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${thread.sender} - ${thread.time}',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              _StatusPill(
                label: thread.status,
                color: statusColor,
                unread: thread.unread,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(thread.body),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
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
          unread ? Icons.mark_email_unread_outlined : Icons.done_all,
          size: 15,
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

class _Notice extends StatelessWidget {
  const _Notice({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFFE0F2FE),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      children: [
        const Icon(
          Icons.notifications_active_outlined,
          color: Color(0xFF0369A1),
        ),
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

class _ComposerPreview extends StatelessWidget {
  const _ComposerPreview();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      children: [
        const Expanded(child: Text('Write a child-focused update...')),
        IconButton(
          tooltip: 'Tone check',
          onPressed: () {},
          icon: const Icon(Icons.psychology_alt_outlined),
        ),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.send_outlined, size: 18),
          label: const Text('Send'),
        ),
      ],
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

class _MessageThread {
  const _MessageThread(
    this.sender,
    this.title,
    this.body,
    this.time,
    this.status,
    this.unread,
    this.alignedRight,
  );
  final String sender;
  final String title;
  final String body;
  final String time;
  final String status;
  final bool unread;
  final bool alignedRight;
}
