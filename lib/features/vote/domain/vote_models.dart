import '../../recommendation/domain/recommendation_models.dart';

class LocalVote {
  const LocalVote({
    required this.voterName,
    required this.candidate,
    required this.score,
    required this.isRejected,
  });

  final String voterName;
  final RecommendationCandidate candidate;
  final double score;
  final bool isRejected;
}

class VoteResult {
  const VoteResult({
    required this.candidate,
    required this.finalScore,
    required this.averageScore,
    required this.rejectCount,
  });

  final RecommendationCandidate candidate;
  final double finalScore;
  final double averageScore;
  final int rejectCount;
}
