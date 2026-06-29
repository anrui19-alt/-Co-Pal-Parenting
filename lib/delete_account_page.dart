import 'package:flutter/material.dart';

class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({super.key, required this.onAccountDeleted});

  final VoidCallback onAccountDeleted;

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  final _passwordController = TextEditingController();
  bool _understandsSharedRecords = false;
  bool _understandsNoSignIn = false;

  bool get _canDelete =>
      _passwordController.text.length >= 8 &&
      _understandsSharedRecords &&
      _understandsNoSignIn;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete account?'),
        content: const Text(
          'This will sign you out and record your account deletion request. Shared parenting records may be retained for the other co-parent as described in the Privacy Policy.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete account'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      widget.onAccountDeleted();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Delete Account')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          const _WarningCard(),
          const SizedBox(height: 16),
          TextField(
            controller: _passwordController,
            obscureText: true,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Re-enter password',
              helperText: 'Required before account deletion.',
              prefixIcon: Icon(Icons.lock_outline),
            ),
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            value: _understandsSharedRecords,
            onChanged: (value) =>
                setState(() => _understandsSharedRecords = value ?? false),
            title: const Text(
              'I understand shared calendar, expense and chat records may be retained for the other co-parent.',
            ),
          ),
          CheckboxListTile(
            value: _understandsNoSignIn,
            onChanged: (value) =>
                setState(() => _understandsNoSignIn = value ?? false),
            title: const Text(
              'I understand this account will no longer be able to sign in after deletion is completed.',
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _canDelete ? _confirmDelete : null,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete account'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFB91C1C),
            ),
          ),
        ],
      ),
    );
  }
}

class _WarningCard extends StatelessWidget {
  const _WarningCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF7ED),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Row(
              children: [
                Icon(Icons.warning_amber_outlined, color: Color(0xFFC2410C)),
                SizedBox(width: 10),
                Text(
                  'Important',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              'Co-Pal is designed to preserve shared parenting records. Account deletion should remove or anonymise personal profile details, but it should not silently erase shared evidence for another parent.',
              style: TextStyle(height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
