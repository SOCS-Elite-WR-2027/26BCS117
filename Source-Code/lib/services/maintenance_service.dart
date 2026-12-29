import '../models/models.dart';

/// Tracks private home maintenance reports for a sit.
class MaintenanceService {
  final List<MaintenanceReport> _reports = [];

  MaintenanceReport createReport({
    required SitRequest sit,
    required User sitter,
    required String category,
    required String description,
    String photoRef = '',
  }) {
    if (sit.acceptedSitterId != sitter.id) {
      throw StateError('Only the accepted sitter can report home issues.');
    }
    final report = MaintenanceReport(
      id: 'mr-${DateTime.now().microsecondsSinceEpoch}',
      sitId: sit.id,
      reportedById: sitter.id,
      category: category.trim(),
      description: description.trim(),
      photoRef: photoRef,
      createdAt: DateTime.now(),
    );
    _reports.add(report);
    return report;
  }

  MaintenanceReport updateStatus(String reportId, ReportStatus status) {
    final idx = _reports.indexWhere((r) => r.id == reportId);
    if (idx == -1) throw StateError('Maintenance report not found.');
    final old = _reports[idx];
    final updated = MaintenanceReport(
      id: old.id,
      sitId: old.sitId,
      reportedById: old.reportedById,
      category: old.category,
      description: old.description,
      photoRef: old.photoRef,
      status: status,
      createdAt: old.createdAt,
    );
    _reports[idx] = updated;
    return updated;
  }

  List<MaintenanceReport> visibleTo(User viewer, SitRequest sit) {
    final allowed =
        viewer.id == sit.ownerId || viewer.id == sit.acceptedSitterId;
    if (!allowed) return const [];
    return _reports.where((r) => r.sitId == sit.id).toList();
  }
}
