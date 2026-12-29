import 'package:material_ui/material_ui.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calendar')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.calendar_month_outlined),
              title: Text('No scheduled sits'),
              subtitle: Text('Your sit requests, accepted sits, and availability will appear here.'),
            ),
          ),
        ],
      ),
    );
  }
}
