import '../models/models.dart';

class SitMatch {
  const SitMatch({
    required this.sit,
    required this.home,
    required this.score,
    required this.reasons,
  });

  final SitRequest sit;
  final Home home;
  final int score;
  final List<String> reasons;
}

/// Explainable smart matching using approximate area, availability, and experience.
class MatchingService {
  static List<SitMatch> rankSits({
    required User sitter,
    required List<SitRequest> sits,
    required List<Home> homes,
    String neighbourhoodFilter = '',
  }) {
    final homeById = {for (final h in homes) h.id: h};
    final needle = neighbourhoodFilter.trim().toLowerCase();
    final exp = '${sitter.plantExperience} ${sitter.petExperience}'.toLowerCase();

    final matches = <SitMatch>[];
    for (final sit in sits) {
      if (sit.status != SitStatus.open) continue;
      final home = homeById[sit.homeId];
      if (home == null) continue;
      if (needle.isNotEmpty &&
          !home.approximateArea.toLowerCase().contains(needle)) {
        continue;
      }

      var score = 0;
      final reasons = <String>[];

      if (sitter.neighbourhood.isNotEmpty &&
          home.approximateArea
              .toLowerCase()
              .contains(sitter.neighbourhood.toLowerCase())) {
        score += 40;
        reasons.add('Same approximate neighbourhood');
      }

      final requiredTokens = sit.requiredExperience
          .toLowerCase()
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty);
      for (final token in requiredTokens) {
        if (exp.contains(token)) {
          score += 25;
          reasons.add('Matches $token experience');
        }
      }

      if (sitter.availabilityNote.isNotEmpty) {
        score += 15;
        reasons.add('Availability listed on profile');
      }

      matches.add(SitMatch(sit: sit, home: home, score: score, reasons: reasons));
    }

    matches.sort((a, b) => b.score.compareTo(a.score));
    return matches;
  }
}
