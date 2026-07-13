import 'package:flutter/material.dart';
import 'profile_card.dart';
import 'profile_model.dart';
import 'profile_repository.dart';

/// A few known-good avatar image URLs to pick from in the add dialog.
const _avatarOptions = <({String label, String url})>[
  (label: 'Avatar 1', url: 'https://i.pravatar.cc/300?img=12'),
  (label: 'Avatar 2', url: 'https://i.pravatar.cc/300?img=32'),
  (label: 'Avatar 3', url: 'https://i.pravatar.cc/300?img=47'),
  (label: 'Avatar 4', url: 'https://i.pravatar.cc/300?img=5'),
  (label: 'Avatar 5', url: 'https://i.pravatar.cc/300?img=68'),
  (label: 'Avatar 6', url: 'https://i.pravatar.cc/300?img=15'),
];

class ProfileListScreen extends StatefulWidget {
  const ProfileListScreen({super.key});

  @override
  State<ProfileListScreen> createState() => _ProfileListScreenState();
}

class _ProfileListScreenState extends State<ProfileListScreen> {
  final _repo = ProfileRepository();
  List<Profile> _profiles = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final profiles = await _repo.load();
    setState(() {
      _profiles = profiles;
      _loading = false;
    });
  }

  Future<void> _openAddDialog() async {
    final profile = await showDialog<Profile>(
      context: context,
      builder: (_) => const _AddProfileDialog(),
    );
    if (profile == null) return;
    setState(() => _profiles.add(profile));
    _repo.save(_profiles);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profiles')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _profiles.isEmpty
              ? const Center(child: Text('No profiles yet. Tap “Add”.'))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: _profiles.length,
                  itemBuilder: (_, i) {
                    final p = _profiles[i];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ProfileCard(
                        name: p.name,
                        designation: p.designation,
                        avatarUrl: p.avatarUrl,
                        stats: p.stats,
                      ),
                    );
                  },
                ),
    );
  }
}

class _AddProfileDialog extends StatefulWidget {
  const _AddProfileDialog();

  @override
  State<_AddProfileDialog> createState() => _AddProfileDialogState();
}

class _AddProfileDialogState extends State<_AddProfileDialog> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _designation = TextEditingController();
  final _posts = TextEditingController();
  final _followers = TextEditingController();
  final _following = TextEditingController();

  String? _avatarUrl; // selected from the dropdown

  @override
  void dispose() {
    _name.dispose();
    _designation.dispose();
    _posts.dispose();
    _followers.dispose();
    _following.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Profile(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: _name.text.trim(),
        designation: _designation.text.trim(),
        avatarUrl: _avatarUrl!,
        posts: _posts.text.trim().isEmpty ? '0' : _posts.text.trim(),
        followers:
            _followers.text.trim().isEmpty ? '0' : _followers.text.trim(),
        following:
            _following.text.trim().isEmpty ? '0' : _following.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Profile'),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _field(_name, 'Name', validator: _required),
                _field(_designation, 'Designation', validator: _required),
                _avatarDropdown(),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _field(_posts, 'Posts', number: true)),
                    const SizedBox(width: 8),
                    Expanded(
                        child: _field(_followers, 'Followers', number: true)),
                    const SizedBox(width: 8),
                    Expanded(
                        child: _field(_following, 'Following', number: true)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Add')),
      ],
    );
  }

  Widget _avatarDropdown() {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          backgroundImage:
              _avatarUrl != null ? NetworkImage(_avatarUrl!) : null,
          child: _avatarUrl == null ? const Icon(Icons.person) : null,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: DropdownButtonFormField<String>(
            initialValue: _avatarUrl,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Avatar',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            validator: (v) => v == null ? 'Pick an avatar' : null,
            items: [
              for (final a in _avatarOptions)
                DropdownMenuItem(value: a.url, child: Text(a.label)),
            ],
            onChanged: (v) => setState(() => _avatarUrl = v),
          ),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    String? Function(String?)? validator,
    bool number = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: number ? TextInputType.number : null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
      ),
    );
  }
}
