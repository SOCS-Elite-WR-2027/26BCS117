import '../models/models.dart';

/// Enforces visibility rules for exact addresses, entry instructions, and house manuals.
class AccessControlService {
  static bool canViewPrivateHomeDetails({
    required User viewer,
    required Home home,
    required SitRequest sit,
    required DateTime now,
  }) {
    if (viewer.id == home.ownerId) return true;
    final isAcceptedSitter = sit.acceptedSitterId == viewer.id;
    if (!isAcceptedSitter) return false;
    final windowStart = sit.startDate.subtract(const Duration(hours: 24));
    final windowEnd = sit.endDate.add(const Duration(hours: 24));
    return !now.isBefore(windowStart) && !now.isAfter(windowEnd);
  }

  /// Returns a redacted copy suitable for public search results.
  static Home redactForPublic(Home home) => Home(
        id: home.id,
        ownerId: home.ownerId,
        title: home.title,
        approximateArea: home.approximateArea,
        description: home.description,
        plantsInfo: home.plantsInfo,
        petCareNeeds: home.petCareNeeds,
        parcelInstructions: home.parcelInstructions,
        householdNotes: home.householdNotes,
        photoUrls: home.photoUrls,
      );
}
