import '../models/models.dart';

/// Optional, time-limited live location sharing for an active sit.
/// Off by default, requires explicit consent, stores no history, and auto-stops when the sit ends.
class LocationShareService {
  LocationShareSession startSharing({
    required SitRequest sit,
    required User sitter,
    required bool explicitConsent,
    required String currentLabel,
    required DateTime now,
  }) {
    if (!explicitConsent) {
      throw StateError('Explicit sitter consent is required to start location sharing.');
    }
    if (sit.acceptedSitterId != sitter.id) {
      throw StateError('Only the accepted sitter can share location for this sit.');
    }
    if (sit.status != SitStatus.active || now.isAfter(sit.endDate)) {
      throw StateError('Location sharing is only allowed during an active sit.');
    }
    return LocationShareSession(
      id: 'loc-${DateTime.now().microsecondsSinceEpoch}',
      sitId: sit.id,
      sitterId: sitter.id,
      ownerId: sit.ownerId,
      isActive: true,
      consentGiven: true,
      expiresAt: sit.endDate,
      currentLabel: currentLabel.trim(),
    );
  }

  LocationShareSession stopSharing(LocationShareSession session) =>
      LocationShareSession(
        id: session.id,
        sitId: session.sitId,
        sitterId: session.sitterId,
        ownerId: session.ownerId,
        isActive: false,
        consentGiven: false,
        expiresAt: null,
        currentLabel: '',
      );

  /// Only the approved owner (and sharing sitter) can see active status; auto-stops after sit end.
  bool canView({
    required User viewer,
    required LocationShareSession session,
    required SitRequest sit,
    required DateTime now,
  }) {
    if (!session.isActive || !session.consentGiven) return false;
    if (sit.status == SitStatus.completed || sit.status == SitStatus.cancelled) {
      return false;
    }
    if (session.expiresAt != null && now.isAfter(session.expiresAt!)) {
      return false;
    }
    return viewer.id == session.ownerId || viewer.id == session.sitterId;
  }
}
