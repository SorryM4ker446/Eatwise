import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../recommendation/domain/recommendation_models.dart';

final stagedVoteCandidatesProvider =
    NotifierProvider<
      StagedVoteCandidatesNotifier,
      List<RecommendationCandidate>
    >(StagedVoteCandidatesNotifier.new);

class StagedVoteCandidatesNotifier
    extends Notifier<List<RecommendationCandidate>> {
  @override
  List<RecommendationCandidate> build() => const [];

  void add(RecommendationCandidate candidate) {
    if (state.any((item) => item.id == candidate.id)) return;
    state = [...state, candidate];
  }

  void clear() {
    state = const [];
  }
}

void stageVoteCandidate(WidgetRef ref, RecommendationCandidate candidate) {
  ref.read(stagedVoteCandidatesProvider.notifier).add(candidate);
}
