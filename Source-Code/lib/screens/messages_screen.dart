import 'package:material_ui/material_ui.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.chat_bubble_outline),
              title: Text('No conversations yet'),
              subtitle: Text('Per-sit messaging and the AI help assistant will appear here.'),
            ),
          ),
        ],
      ),
    );
  }
}
