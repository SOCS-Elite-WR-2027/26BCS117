import '../models/models.dart';

/// Validates sit dates and prevents overlapping bookings.
class SchedulingService {
  static bool isValidRange(DateTime start, DateTime end) =>
      end.isAfter(start);

  static bool rangesOverlap(
    DateTime aStart,
    DateTime aEnd,
    DateTime bStart,
    DateTime bEnd,
  ) =>
      aStart.isBefore(bEnd) && bStart.isBefore(aEnd);

  static bool hasConflict({
    required List<SitRequest> existing,
    required DateTime start,
    required DateTime end,
    String? ownerId,
    String? sitterId,
    String? ignoreSitId,
  }) {
    for (final sit in existing) {
      if (sit.id == ignoreSitId || sit.status == SitStatus.cancelled) continue;
      final matchesOwner = ownerId != null && sit.ownerId == ownerId;
      final matchesSitter = sitterId != null && sit.acceptedSitterId == sitterId;
      if ((matchesOwner || matchesSitter) &&
          rangesOverlap(start, end, sit.startDate, sit.endDate)) {
        return true;
      }
    }
    return false;
  }
}
