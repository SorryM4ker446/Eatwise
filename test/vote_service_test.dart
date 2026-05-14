import 'package:eatable/core/services/cloud_sync_service.dart';
import 'package:eatable/features/recommendation/domain/recommendation_models.dart';
import 'package:eatable/features/vote/application/vote_service.dart';
import 'package:eatable/features/vote/domain/vote_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('vote tie prefers option without reject', () {
    const a = RecommendationCandidate(
      id: 'a',
      targetType: 'food',
      title: 'A',
      category: '快餐',
      price: 30,
      distanceKm: 1,
    );
    const b = RecommendationCandidate(
      id: 'b',
      targetType: 'food',
      title: 'B',
      category: '快餐',
      price: 30,
      distanceKm: 1,
    );

    final results = const VoteService().calculate(
      [a, b],
      const [
        LocalVote(voterName: '甲', candidate: a, score: 5, isRejected: true),
        LocalVote(voterName: '甲', candidate: b, score: 5, isRejected: false),
      ],
    );

    expect(results.first.candidate.id, 'b');
  });

  test('remote vote aggregator ranks by average score and rejects', () {
    final results = const RemoteVoteAggregator().aggregate(
      {
        'a': {'title': 'A', 'price': 30, 'distance_km': 1.0},
        'b': {'title': 'B', 'price': 30, 'distance_km': 1.0},
      },
      [
        {'option_id': 'a', 'score': 5, 'is_rejected': true},
        {'option_id': 'b', 'score': 5, 'is_rejected': false},
      ],
    );

    expect(results.first.optionId, 'b');
    expect(results.first.voteCount, 1);
  });

  test('vote room settings exposes expiry and candidate controls', () {
    final now = DateTime(2026, 5, 14, 12);
    const settings = VoteRoomSettings(
      title: '午饭投票',
      budget: 60,
      maxDistanceKm: 2,
      candidateCount: 5,
      expiresIn: Duration(hours: 2),
      allowNewCandidates: true,
    );

    expect(settings.expiresAt(now), DateTime(2026, 5, 14, 14));
    expect(settings.allowNewCandidates, isTrue);
  });
}
