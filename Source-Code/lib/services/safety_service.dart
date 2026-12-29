import '../models/models.dart';

class SafetyReport {
  const SafetyReport({
    required this.id,
    required this.reporterId,
    required this.targetUserId,
    required this.reason,
    required this.createdAt,
  });

  final String id;
  final String reporterId;
  final String targetUserId;
  final String reason;
  final DateTime createdAt;
}

/// Reporting, blocking, admin review queue, and emergency contact gating.
class SafetyService {
  final List<SafetyReport> _reports = [];
  final Map<String, Set<String>> _blockedByUser = {};

  SafetyReport reportUser({
    required User reporter,
    required String targetUserId,
    required String reason,
  }) {
    final report = SafetyReport(
      id: 'sr-${DateTime.now().microsecondsSinceEpoch}',
      reporterId: reporter.id,
      targetUserId: targetUserId,
      reason: reason.trim(),
      createdAt: DateTime.now(),
    );
    _reports.add(report);
    return report;
  }

  void blockUser({required String blockerId, required String blockedUserId}) {
    _blockedByUser.putIfAbsent(blockerId, () => <String>{}).add(blockedUserId);
  }

  bool isBlocked(String blockerId, String targetUserId) =>
      _blockedByUser[blockerId]?.contains(targetUserId) ?? false;

  List<SafetyReport> adminReviewList(User actor) {
    if (!actor.isAdmin) {
      throw StateError('Only admins can view the safety review list.');
    }
    return List.unmodifiable(_reports);
  }

  String? emergencyContactFor({
    required User viewer,
    required Home home,
    required SitRequest sit,
  }) {
    final isParticipant =
        viewer.id == sit.ownerId || viewer.id == sit.acceptedSitterId;
    if (!isParticipant || sit.status != SitStatus.active) return null;
    return home.emergencyContact;
  }
}
