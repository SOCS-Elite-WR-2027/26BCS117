import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.authService});

  final AuthService? authService;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final AuthService _auth = widget.authService ?? AuthService();
  final _nameCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();
  final _neighbourhoodCtrl = TextEditingController();
  final _plantCtrl = TextEditingController();
  final _petCtrl = TextEditingController();
  final _availabilityCtrl = TextEditingController();
  UserRole _role = UserRole.sitter;
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    _syncFields();
  }

  void _syncFields() {
    final user = _auth.currentUser;
    if (user == null) return;
    _nameCtrl.text = user.name;
    _bioCtrl.text = user.bio;
    _neighbourhoodCtrl.text = user.neighbourhood;
    _plantCtrl.text = user.plantExperience;
    _petCtrl.text = user.petExperience;
    _availabilityCtrl.text = user.availabilityNote;
    _role = user.role;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _bioCtrl.dispose();
    _neighbourhoodCtrl.dispose();
    _plantCtrl.dispose();
    _petCtrl.dispose();
    _availabilityCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final user = _auth.currentUser;
    if (user == null) return;
    await _auth.updateUser(
      user.copyWith(
        name: _nameCtrl.text.trim(),
        bio: _bioCtrl.text.trim(),
        neighbourhood: _neighbourhoodCtrl.text.trim(),
        plantExperience: _plantCtrl.text.trim(),
        petExperience: _petCtrl.text.trim(),
        availabilityNote: _availabilityCtrl.text.trim(),
        role: _role,
      ),
    );
    if (!mounted) return;
    setState(() => _editing = false);
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          if (user != null)
            IconButton(
              icon: Icon(_editing ? Icons.close : Icons.edit_outlined),
              onPressed: () => setState(() {
                _editing = !_editing;
                _syncFields();
              }),
            ),
        ],
      ),
      body: user == null
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                Card(
                  child: ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text('Not signed in'),
                    subtitle: Text('Sign in to view and edit your profile, experience, and availability.'),
                  ),
                ),
              ],
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (!_editing) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user.name, style: Theme.of(context).textTheme.headlineSmall),
                          const SizedBox(height: 4),
                          Text('${user.role.name.toUpperCase()} • ${user.neighbourhood}'),
                          const SizedBox(height: 12),
                          Text(user.bio.isEmpty ? 'No bio added yet.' : user.bio),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.local_florist_outlined),
                          title: const Text('Plant experience'),
                          subtitle: Text(user.plantExperience.isEmpty ? 'Not specified' : user.plantExperience),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.pets_outlined),
                          title: const Text('Pet experience'),
                          subtitle: Text(user.petExperience.isEmpty ? 'Not specified' : user.petExperience),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.event_available_outlined),
                          title: const Text('Availability'),
                          subtitle: Text(user.availabilityNote.isEmpty ? 'Not specified' : user.availabilityNote),
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Full name')),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<UserRole>(
                    value: _role,
                    decoration: const InputDecoration(labelText: 'Role'),
                    items: UserRole.values
                        .map((r) => DropdownMenuItem(value: r, child: Text(r.name)))
                        .toList(),
                    onChanged: (r) => setState(() => _role = r ?? _role),
                  ),
                  const SizedBox(height: 12),
                  TextField(controller: _neighbourhoodCtrl, decoration: const InputDecoration(labelText: 'Neighbourhood')),
                  const SizedBox(height: 12),
                  TextField(controller: _bioCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Bio')),
                  const SizedBox(height: 12),
                  TextField(controller: _plantCtrl, decoration: const InputDecoration(labelText: 'Plant experience')),
                  const SizedBox(height: 12),
                  TextField(controller: _petCtrl, decoration: const InputDecoration(labelText: 'Pet experience')),
                  const SizedBox(height: 12),
                  TextField(controller: _availabilityCtrl, decoration: const InputDecoration(labelText: 'Availability')),
                  const SizedBox(height: 16),
                  FilledButton(onPressed: _save, child: const Text('Save profile')),
                ],
              ],
            ),
    );
  }
}
