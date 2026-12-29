import '../models/models.dart';

/// Manages non-government-ID sitter verification requests and admin approvals.
class VerificationRequest {
  const VerificationRequest({
    required this.userId,
    required this.referenceNote,
    required this.experienceSummary,
    required this.requestedAt,
  });

  final String userId;
  final String referenceNote;
  final String experienceSummary;
  final DateTime requestedAt;
}

class VerificationService {
  final List<VerificationRequest> _requests = [];

  List<VerificationRequest> get pendingRequests => List.unmodifiable(_requests);

  User submitRequest({
    required User user,
    required String referenceNote,
    required String experienceSummary,
  }) {
    _requests.removeWhere((r) => r.userId == user.id);
    _requests.add(
      VerificationRequest(
        userId: user.id,
        referenceNote: referenceNote.trim(),
        experienceSummary: experienceSummary.trim(),
        requestedAt: DateTime.now(),
      ),
    );
    return user.copyWith(verificationStatus: VerificationStatus.pending);
  }

  /// Only admins may change a user's verification status.
  User setStatusByAdmin({
    required User actor,
    required User target,
    required VerificationStatus status,
  }) {
    if (!actor.isAdmin) {
      throw StateError('Only admins can update verification status.');
    }
    if (status != VerificationStatus.pending) {
      _requests.removeWhere((r) => r.userId == target.id);
    }
    return target.copyWith(verificationStatus: status);
  }
}
