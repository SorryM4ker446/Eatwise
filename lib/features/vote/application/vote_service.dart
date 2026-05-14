import 'package:collection/collection.dart';

import '../domain/vote_models.dart';
import '../../recommendation/domain/recommendation_models.dart';

class VoteService {
  const VoteService();

  List<VoteResult> calculate(
    List<RecommendationCandidate> candidates,
    List<LocalVote> votes,
  ) {
    final results = <VoteResult>[];
    for (final candidate in candidates) {
      final candidateVotes = votes
          .where((vote) => vote.candidate.id == candidate.id)
          .toList();
      if (candidateVotes.isEmpty) {
        results.add(
          VoteResult(
            candidate: candidate,
            finalScore: 0,
            averageScore: 0,
            rejectCount: 0,
          ),
        );
        continue;
      }
      final average = candidateVotes.map((e) => e.score).average;
      final rejects = candidateVotes.where((e) => e.isRejected).length;
      final distanceAdvantage = candidate.distanceKm == null
          ? 0.2
          : (1 / (1 + candidate.distanceKm!)).clamp(0, 1);
      final budgetAdvantage = candidate.price == null
          ? 0.2
          : (1 / (1 + candidate.price! / 50)).clamp(0, 1);
      final finalScore =
          average - rejects * 2 + distanceAdvantage + budgetAdvantage;
      results.add(
        VoteResult(
          candidate: candidate,
          finalScore: finalScore,
          averageScore: average,
          rejectCount: rejects,
        ),
      );
    }
    results.sort((a, b) {
      final score = b.finalScore.compareTo(a.finalScore);
      if (score != 0) return score;
      final reject = a.rejectCount.compareTo(b.rejectCount);
      if (reject != 0) return reject;
      final distance = (a.candidate.distanceKm ?? 999).compareTo(
        b.candidate.distanceKm ?? 999,
      );
      if (distance != 0) return distance;
      return (a.candidate.price ?? 999).compareTo(b.candidate.price ?? 999);
    });
    return results;
  }
}
