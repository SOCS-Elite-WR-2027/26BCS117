import 'package:material_ui/material_ui.dart';

import '../data/demo_data.dart';
import '../services/matching_service.dart';

class SitsScreen extends StatefulWidget {
  const SitsScreen({super.key});

  @override
  State<SitsScreen> createState() => _SitsScreenState();
}

class _SitsScreenState extends State<SitsScreen> {
  String _areaFilter = '';

  @override
  Widget build(BuildContext context) {
    final matches = MatchingService.rankSits(
      sitter: DemoData.users[1],
      sits: DemoData.sits,
      homes: DemoData.homes,
      neighbourhoodFilter: _areaFilter,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Sits')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                labelText: 'Filter by approximate neighbourhood',
              ),
              onChanged: (v) => setState(() => _areaFilter = v),
            ),
          ),
          Expanded(
            child: matches.isEmpty
                ? const Center(child: Text('No matching open sits.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: matches.length,
                    itemBuilder: (context, index) {
                      final m = matches[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      m.home.title,
                                      style: Theme.of(context).textTheme.titleMedium,
                                    ),
                                  ),
                                  Chip(label: Text('${m.score}% match')),
                                ],
                              ),
                              Text('Area: ${m.home.approximateArea}'),
                              const SizedBox(height: 6),
                              Text(m.sit.tasksSummary),
                              if (m.reasons.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: m.reasons
                                      .map((r) => Chip(
                                            label: Text(r),
                                            visualDensity: VisualDensity.compact,
                                          ))
                                      .toList(),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
