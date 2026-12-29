import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/access_control_service.dart';

class HouseManualScreen extends StatelessWidget {
  const HouseManualScreen({
    super.key,
    required this.viewer,
    required this.home,
    required this.sit,
    required this.manual,
    this.now,
  });

  final User viewer;
  final Home home;
  final SitRequest sit;
  final HouseManual manual;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final allowed = AccessControlService.canViewPrivateHomeDetails(
      viewer: viewer,
      home: home,
      sit: sit,
      now: now ?? DateTime.now(),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Digital House Manual')),
      body: !allowed
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'This private house manual is visible only to the owner and accepted sitter during the permitted sit period.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _Section(title: 'Appliances', body: manual.applianceInstructions),
                _Section(title: 'Wi-Fi', body: manual.wifiDetails),
                _Section(title: 'Rubbish Collection', body: manual.rubbishGuidance),
                _Section(title: 'Plant Routine', body: manual.plantRoutine),
                _Section(title: 'Pet Routine', body: manual.petRoutine),
                _Section(title: 'Household Notes', body: manual.householdNotes),
              ],
            ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(body.isEmpty ? 'Not provided yet.' : body),
      ),
    );
  }
}
