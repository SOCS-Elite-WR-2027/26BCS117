import '../models/models.dart';

/// Post-sit reviews preventing duplicate entries per author and sit.
class ReviewService {
  final List<Review> _reviews = [];

  Review addReview({
    required SitRequest sit,
    required User author,
    required String targetUserId,
    required int rating,
    required String comment,
  }) {
    if (sit.status != SitStatus.completed) {
      throw StateError('Reviews can only be left after a sit is completed.');
    }
    if (rating < 1 || rating > 5) {
      throw RangeError('Rating must be between 1 and 5.');
    }
    final duplicate = _reviews.any(
      (r) => r.sitId == sit.id && r.authorId == author.id,
    );
    if (duplicate) {
      throw StateError('You have already reviewed this sit.');
    }
    final review = Review(
      id: 'rev-${DateTime.now().microsecondsSinceEpoch}',
      sitId: sit.id,
      authorId: author.id,
      targetUserId: targetUserId,
      rating: rating,
      comment: comment.trim(),
      createdAt: DateTime.now(),
    );
    _reviews.add(review);
    return review;
  }

  double averageRating(String userId) {
    final list = _reviews.where((r) => r.targetUserId == userId).toList();
    if (list.isEmpty) return 0;
    final total = list.fold<int>(0, (sum, r) => sum + r.rating);
    return total / list.length;
  }

  int completedSitsFor(String userId, List<SitRequest> sits) => sits
      .where(
        (s) =>
            s.status == SitStatus.completed &&
            (s.ownerId == userId || s.acceptedSitterId == userId),
      )
      .length;
}
