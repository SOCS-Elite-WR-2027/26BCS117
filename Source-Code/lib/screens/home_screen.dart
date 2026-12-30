import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('HomeSitter')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Trusted home & pet care', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  const Text('Manage sits, checklists, plant and pet reminders, parcels, and home manuals in one place.'),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(onPressed: () => onNavigate(1), icon: const Icon(Icons.search), label: const Text('Browse Sits')),
                      OutlinedButton.icon(onPressed: () => onNavigate(2), icon: const Icon(Icons.house), label: const Text('My Home')),
                      OutlinedButton.icon(onPressed: () => onNavigate(3), icon: const Icon(Icons.calendar_month), label: const Text('Calendar')),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Quick Entry Points', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Reminders'),
                  subtitle: const Text('Plant watering, pet feeding & checklist alerts'),
                  onTap: () => onNavigate(1),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.menu_book_outlined),
                  title: const Text('Digital House Manual'),
                  subtitle: const Text('Private instructions for accepted sitters'),
                  onTap: () => onNavigate(2),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: const Text('Parcel Log'),
                  subtitle: const Text('Track deliveries received during a sit'),
                  onTap: () => onNavigate(1),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.build_outlined),
                  title: const Text('Maintenance Reports'),
                  subtitle: const Text('Report home issues with status tracking'),
                  onTap: () => onNavigate(2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
