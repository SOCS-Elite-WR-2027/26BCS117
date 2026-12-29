import 'package:material_ui/material_ui.dart';

import '../data/demo_data.dart';
import '../services/assistant_service.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final _inputCtrl = TextEditingController();
  final List<(String sender, String text)> _thread = [
    ('Owner', 'Thanks for looking after Mochi, Pepper, and the herbs!'),
  ];

  void _send({bool askAssistant = false}) {
    final text = _inputCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _thread.add(('You', text));
      if (askAssistant) {
        final reply = AssistantService.answerQuestion(
          question: text,
          manual: DemoData.houseManuals.first,
          checklistItems: DemoData.checklistItems,
          emergencyContact: DemoData.homes.first.emergencyContact,
        );
        _thread.add(('AI Helper', reply));
      }
    });
    _inputCtrl.clear();
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _thread.length,
              itemBuilder: (context, index) {
                final (sender, body) = _thread[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(sender),
                    subtitle: Text(body),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputCtrl,
                    decoration: const InputDecoration(hintText: 'Message or ask the helper...'),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(onPressed: () => _send(askAssistant: true), child: const Text('Ask AI')),
                const SizedBox(width: 4),
                FilledButton(onPressed: () => _send(), child: const Text('Send')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
