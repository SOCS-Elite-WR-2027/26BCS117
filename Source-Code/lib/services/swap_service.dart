import '../models/models.dart';

/// Opt-in, no-payment home swap between verified families with completed sits.
class SwapService {
  final List<SwapOffer> _offers = [];

  List<SwapOffer> get offers => List.unmodifiable(_offers);

  SwapOffer propose({
    required User fromUser,
    required User toUser,
    required int fromCompletedSits,
    required int toCompletedSits,
    required String datesSummary,
  }) {
    if (fromUser.verificationStatus != VerificationStatus.verified ||
        toUser.verificationStatus != VerificationStatus.verified) {
      throw StateError('Both families must be verified to propose a home swap.');
    }
    if (fromCompletedSits < 1 || toCompletedSits < 1) {
      throw StateError('Both families must have at least one completed sit.');
    }
    final offer = SwapOffer(
      id: 'swp-${DateTime.now().microsecondsSinceEpoch}',
      fromUserId: fromUser.id,
      toUserId: toUser.id,
      datesSummary: datesSummary.trim(),
      status: SwapStatus.ownerAccepted,
      fromAccepted: true,
    );
    _offers.add(offer);
    return offer;
  }

  SwapOffer respond({required String offerId, required bool accept}) {
    final idx = _offers.indexWhere((o) => o.id == offerId);
    if (idx == -1) throw StateError('Swap offer not found.');
    final old = _offers[idx];
    final updated = SwapOffer(
      id: old.id,
      fromUserId: old.fromUserId,
      toUserId: old.toUserId,
      datesSummary: old.datesSummary,
      status: accept && old.fromAccepted
          ? SwapStatus.accepted
          : SwapStatus.declined,
      fromAccepted: old.fromAccepted,
      toAccepted: accept,
    );
    _offers[idx] = updated;
    return updated;
  }
}
