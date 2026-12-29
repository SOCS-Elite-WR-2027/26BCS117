import 'package:material_ui/material_ui.dart';

class SitsScreen extends StatelessWidget {
  const SitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sits')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.pets_outlined),
              title: Text('No sits yet'),
              subtitle: Text('Open sits, smart matches, parcel log, and reminders will appear here.'),
            ),
          ),
        ],
      ),
    );
  }
}
