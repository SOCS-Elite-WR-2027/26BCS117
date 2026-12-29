import 'package:material_ui/material_ui.dart';

class MyHomeScreen extends StatelessWidget {
  const MyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Home')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.house_outlined),
              title: Text('Home profile'),
              subtitle: Text('Add your home details, digital house manual, and maintenance reports here.'),
            ),
          ),
        ],
      ),
    );
  }
}
