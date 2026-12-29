import 'package:material_ui/material_ui.dart';

import '../data/demo_data.dart';
import '../models/models.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key, this.sits});

  final List<SitRequest>? sits;

  @override
  Widget build(BuildContext context) {
    final items = (sits ?? DemoData.sits)
        .where((s) => s.status != SitStatus.cancelled)
        .toList()
      ..sort((a, b) => a.startDate.compareTo(b.startDate));

    return Scaffold(
      appBar: AppBar(title: const Text('Calendar')),
      body: items.isEmpty
          ? const Center(child: Text('No scheduled sits yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final sit = items[index];
                final range =
                    '${sit.startDate.year}-${sit.startDate.month.toString().padLeft(2, '0')}-${sit.startDate.day.toString().padLeft(2, '0')}'
                    ' → '
                    '${sit.endDate.year}-${sit.endDate.month.toString().padLeft(2, '0')}-${sit.endDate.day.toString().padLeft(2, '0')}';
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.event_note_outlined),
                    title: Text(range),
                    subtitle: Text(sit.tasksSummary),
                    trailing: Chip(label: Text(sit.status.name)),
                  ),
                );
              },
            ),
    );
  }
}
