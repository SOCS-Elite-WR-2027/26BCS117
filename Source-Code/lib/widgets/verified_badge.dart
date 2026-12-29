import 'package:material_ui/material_ui.dart';

import '../models/models.dart';

class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({super.key, required this.status});

  final VerificationStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, icon, color) = switch (status) {
      VerificationStatus.verified => ('Verified', Icons.verified, Colors.teal),
      VerificationStatus.pending => ('Pending', Icons.hourglass_top, Colors.amber),
      VerificationStatus.unverified => ('Unverified', Icons.shield_outlined, Colors.grey),
    };
    return Chip(
      avatar: Icon(icon, size: 16, color: color),
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}
