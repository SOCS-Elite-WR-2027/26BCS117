import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Guest'),
              subtitle: Text('Sign in to manage your profile, verification status, reviews, and swaps.'),
            ),
          ),
        ],
      ),
    );
  }
}
