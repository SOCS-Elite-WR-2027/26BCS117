import 'package:material_ui/material_ui.dart';

import '../data/demo_data.dart';
import '../models/models.dart';

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key, this.homes});

  final List<Home>? homes;

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  late final List<Home> _homes = List<Home>.from(widget.homes ?? DemoData.homes);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Home')),
      body: _homes.isEmpty
          ? const Center(child: Text('No homes added yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _homes.length,
              itemBuilder: (context, index) {
                final home = _homes[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(home.title, style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text('Area: ${home.approximateArea}'),
                        const SizedBox(height: 8),
                        Text(home.description),
                        const Divider(height: 24),
                        Text('Plants: ${home.plantsInfo}'),
                        const SizedBox(height: 4),
                        Text('Pets: ${home.petCareNeeds}'),
                        const SizedBox(height: 4),
                        Text('Parcels: ${home.parcelInstructions}'),
                        if (home.householdNotes.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text('Notes: ${home.householdNotes}'),
                        ],
                        const SizedBox(height: 8),
                        const Chip(
                          avatar: Icon(Icons.lock_outline, size: 16),
                          label: Text('Exact address & entry instructions kept private'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
