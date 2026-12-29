import '../models/models.dart';

/// Handles private sitter photo updates with type/size limits and EXIF stripping flags.
class PhotoUpdateService {
  static const allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};
  static const maxBytes = 5 * 1024 * 1024; // 5 MB

  final List<PhotoUpdate> _updates = [];

  PhotoUpdate addPhoto({
    required SitRequest sit,
    required User sitter,
    required String fileName,
    required int sizeBytes,
    required String caption,
  }) {
    if (sit.acceptedSitterId != sitter.id) {
      throw StateError('Only the accepted sitter can post photo updates.');
    }
    final ext = fileName.contains('.') ? fileName.split('.').last.toLowerCase() : '';
    if (!allowedExtensions.contains(ext)) {
      throw StateError('Unsupported file type. Use jpg, jpeg, png, or webp.');
    }
    if (sizeBytes <= 0 || sizeBytes > maxBytes) {
      throw StateError('Photo must be between 1 byte and 5 MB.');
    }
    final update = PhotoUpdate(
      id: 'ph-${DateTime.now().microsecondsSinceEpoch}',
      sitId: sit.id,
      sitterId: sitter.id,
      caption: caption.trim(),
      fileRef: fileName,
      createdAt: DateTime.now(),
      metadataStripped: true,
    );
    _updates.add(update);
    return update;
  }

  List<PhotoUpdate> visibleTo(User viewer, SitRequest sit) {
    final isParticipant =
        viewer.id == sit.ownerId || viewer.id == sit.acceptedSitterId;
    if (!isParticipant) return const [];
    return _updates.where((u) => u.sitId == sit.id).toList();
  }
}
