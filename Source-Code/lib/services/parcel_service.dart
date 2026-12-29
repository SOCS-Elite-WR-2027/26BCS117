import '../models/models.dart';

/// Logs received parcels during a sit and tracks owner collection.
class ParcelService {
  final List<ParcelLog> _parcels = [];

  List<ParcelLog> parcelsForSit(String sitId) =>
      _parcels.where((p) => p.sitId == sitId).toList();

  ParcelLog logParcel({
    required SitRequest sit,
    required User sitter,
    required String note,
    String photoRef = '',
  }) {
    if (sit.acceptedSitterId != sitter.id) {
      throw StateError('Only the accepted sitter can log parcels.');
    }
    final parcel = ParcelLog(
      id: 'pcl-${DateTime.now().microsecondsSinceEpoch}',
      sitId: sit.id,
      loggedBySitterId: sitter.id,
      receivedAt: DateTime.now(),
      note: note.trim(),
      photoRef: photoRef,
    );
    _parcels.add(parcel);
    return parcel;
  }

  ParcelLog markCollected(String parcelId) {
    final idx = _parcels.indexWhere((p) => p.id == parcelId);
    if (idx == -1) throw StateError('Parcel log not found.');
    final old = _parcels[idx];
    final updated = ParcelLog(
      id: old.id,
      sitId: old.sitId,
      loggedBySitterId: old.loggedBySitterId,
      receivedAt: old.receivedAt,
      note: old.note,
      photoRef: old.photoRef,
      collected: true,
    );
    _parcels[idx] = updated;
    return updated;
  }
}
