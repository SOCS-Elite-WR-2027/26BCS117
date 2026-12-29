import '../models/models.dart';
import 'scheduling_service.dart';

/// Handles sitter applications and owner acceptance rules.
class ApplicationService {
  final List<Application> _applications = [];

  List<Application> get applications => List.unmodifiable(_applications);

  Application apply({
    required User sitter,
    required SitRequest sit,
    required String message,
  }) {
    if (sitter.verificationStatus != VerificationStatus.verified) {
      throw StateError('Only verified sitters can apply for a sit.');
    }
    if (sit.status != SitStatus.open) {
      throw StateError('This sit is no longer accepting applications.');
    }
    final app = Application(
      id: 'app-${DateTime.now().millisecondsSinceEpoch}',
      sitId: sit.id,
      sitterId: sitter.id,
      message: message.trim(),
      createdAt: DateTime.now(),
    );
    _applications.add(app);
    return app;
  }

  /// Accepts one application, declines others for the same sit, and blocks overlaps.
  SitRequest accept({
    required SitRequest sit,
    required Application application,
    required List<SitRequest> allSits,
  }) {
    if (sit.acceptedSitterId != null) {
      throw StateError('A sitter has already been accepted for this sit.');
    }
    if (SchedulingService.hasConflict(
      existing: allSits,
      start: sit.startDate,
      end: sit.endDate,
      sitterId: application.sitterId,
      ignoreSitId: sit.id,
    )) {
      throw StateError('This sitter already has an overlapping booking.');
    }

    for (var i = 0; i < _applications.length; i++) {
      final a = _applications[i];
      if (a.sitId != sit.id) continue;
      _applications[i] = Application(
        id: a.id,
        sitId: a.sitId,
        sitterId: a.sitterId,
        message: a.message,
        status: a.id == application.id
            ? ApplicationStatus.accepted
            : ApplicationStatus.declined,
        createdAt: a.createdAt,
      );
    }

    return SitRequest(
      id: sit.id,
      homeId: sit.homeId,
      ownerId: sit.ownerId,
      startDate: sit.startDate,
      endDate: sit.endDate,
      tasksSummary: sit.tasksSummary,
      requiredExperience: sit.requiredExperience,
      status: SitStatus.accepted,
      acceptedSitterId: application.sitterId,
    );
  }
}
