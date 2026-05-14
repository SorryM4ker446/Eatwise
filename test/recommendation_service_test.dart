import 'dart:math';

import 'package:drift/native.dart';
import 'package:eatable/core/services/opening_hours_service.dart';
import 'package:eatable/features/recommendation/application/recommendation_service.dart';
import 'package:eatable/features/recommendation/domain/recommendation_models.dart';
import 'package:eatable/features/shared/data/app_database.dart';
import 'package:eatable/features/shared/data/repositories.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late RecommendationService service;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.seedIfNeeded();
    service = RecommendationService(db);
  });

  tearDown(() => db.close());

  test('blocked item should not appear in recommendation result', () async {
    final foods = await db.select(db.foodItems).get();
    await CatalogRepository(db).updateFoodBlocked(foods.first.id, true);

    final results = await service.recommend(RecommendationInput(maxBudget: 80));

    expect(
      results.any((item) => item.candidate.foodItemId == foods.first.id),
      isFalse,
    );
  });

  test('restriction tags are filtered out', () async {
    final results = await service.recommend(
      RecommendationInput(maxBudget: 80, restrictions: const ['不吃辣']),
    );

    expect(
      results.any((item) => item.candidate.restrictionTags.contains('不吃辣')),
      isFalse,
    );
  });

  test('tight budget filters clearly over-budget options', () async {
    final results = await service.recommend(RecommendationInput(maxBudget: 20));

    expect(results.every((item) => (item.candidate.price ?? 0) <= 27), isTrue);
  });

  test('hard filter excludes blocked candidates', () {
    const blocked = RecommendationCandidate(
      id: 'blocked',
      targetType: 'food',
      title: 'Blocked',
      category: '快餐',
      isBlocked: true,
    );
    const available = RecommendationCandidate(
      id: 'available',
      targetType: 'food',
      title: 'Available',
      category: '快餐',
    );

    final filtered = const HardFilter().apply([
      blocked,
      available,
    ], RecommendationInput());

    expect(filtered.map((item) => item.id), ['available']);
  });

  test('hard filter excludes reliably closed candidates', () {
    const closed = RecommendationCandidate(
      id: 'closed',
      targetType: 'restaurant',
      title: 'Closed',
      category: '餐厅',
      openingStatus: OpeningStatus.closed,
    );
    const unknown = RecommendationCandidate(
      id: 'unknown',
      targetType: 'restaurant',
      title: 'Unknown',
      category: '餐厅',
      openingStatus: OpeningStatus.unknown,
    );

    final filtered = const HardFilter().apply([
      closed,
      unknown,
    ], RecommendationInput());

    expect(filtered.map((item) => item.id), ['unknown']);
  });

  test('low priority candidate is scored lower', () {
    const normal = RecommendationCandidate(
      id: 'normal',
      targetType: 'food',
      title: 'Normal',
      category: '快餐',
      price: 30,
      averageRating: 4,
    );
    const low = RecommendationCandidate(
      id: 'low',
      targetType: 'food',
      title: 'Low',
      category: '快餐',
      price: 30,
      averageRating: 4,
      isLowPriority: true,
    );
    final scorer = SoftScorer();
    final input = RecommendationInput(maxBudget: 50);

    expect(
      scorer.score(low, input).score,
      lessThan(scorer.score(normal, input).score),
    );
  });

  test('short-term rejection lowers score', () {
    const normal = RecommendationCandidate(
      id: 'normal',
      targetType: 'food',
      title: 'Normal',
      category: '快餐',
      price: 30,
      averageRating: 4,
    );
    const rejected = RecommendationCandidate(
      id: 'rejected',
      targetType: 'food',
      title: 'Rejected',
      category: '快餐',
      price: 30,
      averageRating: 4,
      recentlyRejectedCount: 2,
    );
    final scorer = SoftScorer();
    final input = RecommendationInput(maxBudget: 50);

    expect(
      scorer.score(rejected, input).score,
      lessThan(scorer.score(normal, input).score),
    );
  });

  test('recommendation profiles change scoring priorities', () {
    const cheap = RecommendationCandidate(
      id: 'cheap',
      targetType: 'food',
      title: 'Cheap',
      category: '快餐',
      price: 18,
      distanceKm: 4,
      averageRating: 3.2,
      tags: ['快餐'],
    );
    const near = RecommendationCandidate(
      id: 'near',
      targetType: 'food',
      title: 'Near',
      category: '快餐',
      price: 45,
      distanceKm: 0.2,
      averageRating: 3.2,
      tags: ['快餐'],
    );
    const satisfying = RecommendationCandidate(
      id: 'satisfying',
      targetType: 'food',
      title: 'Satisfying',
      category: '快餐',
      price: 45,
      distanceKm: 4,
      averageRating: 4.9,
      hasHistoryRating: true,
      tags: ['快餐'],
    );
    final scorer = SoftScorer(Random(1));

    final budgetInput = RecommendationInput(
      maxBudget: 50,
      maxDistanceKm: 5,
      profile: RecommendationProfile.budgetFirst,
    );
    expect(
      scorer.score(cheap, budgetInput).score,
      greaterThan(scorer.score(near, budgetInput).score),
    );

    final distanceInput = RecommendationInput(
      maxBudget: 50,
      maxDistanceKm: 5,
      profile: RecommendationProfile.distanceFirst,
    );
    expect(
      scorer.score(near, distanceInput).score,
      greaterThan(scorer.score(cheap, distanceInput).score),
    );

    final satisfactionInput = RecommendationInput(
      maxBudget: 50,
      maxDistanceKm: 5,
      profile: RecommendationProfile.satisfactionFirst,
    );
    expect(
      scorer.score(satisfying, satisfactionInput).score,
      greaterThan(scorer.score(cheap, satisfactionInput).score),
    );
  });

  test('health and novelty profiles boost matching candidates', () {
    final now = DateTime(2026, 5, 13, 12);
    const healthy = RecommendationCandidate(
      id: 'healthy',
      targetType: 'food',
      title: 'Healthy',
      category: '轻食',
      price: 35,
      averageRating: 3.7,
      tags: ['减脂', '高蛋白', '清淡'],
    );
    final spicyRecent = RecommendationCandidate(
      id: 'spicy',
      targetType: 'food',
      title: 'Spicy',
      category: '麻辣烫',
      price: 35,
      averageRating: 3.7,
      lastAteAt: now.subtract(const Duration(hours: 6)),
      tags: const ['辣', '饮品'],
    );
    final scorer = SoftScorer(Random(2));

    expect(
      scorer
          .score(
            healthy,
            RecommendationInput(
              maxBudget: 50,
              currentTime: now,
              profile: RecommendationProfile.healthFirst,
            ),
          )
          .score,
      greaterThan(
        scorer
            .score(
              spicyRecent,
              RecommendationInput(
                maxBudget: 50,
                currentTime: now,
                profile: RecommendationProfile.healthFirst,
              ),
            )
            .score,
      ),
    );

    expect(
      scorer
          .score(
            healthy,
            RecommendationInput(
              maxBudget: 50,
              currentTime: now,
              profile: RecommendationProfile.noveltyFirst,
            ),
          )
          .score,
      greaterThan(
        scorer
            .score(
              spicyRecent,
              RecommendationInput(
                maxBudget: 50,
                currentTime: now,
                profile: RecommendationProfile.noveltyFirst,
              ),
            )
            .score,
      ),
    );
  });

  test('external rating is used as cold start rating', () async {
    await CatalogRepository(
      db,
    ).addRestaurant(name: '冷启动小馆', category: '餐厅', externalRating: 4.7);

    final candidates = await service.loadCandidates(RecommendationInput());
    final candidate = candidates.firstWhere((item) => item.title == '冷启动小馆');

    expect(candidate.averageRating, 4.7);
    expect(candidate.hasHistoryRating, isFalse);
  });

  test('risk builder reports recommendation caveats', () {
    final now = DateTime(2026, 5, 13, 12);
    final result = SoftScorer(Random(3)).score(
      RecommendationCandidate(
        id: 'risky',
        targetType: 'food',
        title: 'Risky',
        category: '快餐',
        price: 62,
        distanceKm: 4,
        lastAteAt: now.subtract(const Duration(days: 2)),
        recentlyRejectedCount: 2,
        isLowPriority: true,
      ),
      RecommendationInput(
        maxBudget: 50,
        maxDistanceKm: 3,
        currentTime: now,
        profile: RecommendationProfile.healthFirst,
      ),
    );

    expect(result.riskHints, contains('最近吃过，已降低新鲜度'));
    expect(result.riskHints, contains('预算略高'));
    expect(result.riskHints, contains('距离略远'));
    expect(result.riskHints, contains('低优先级候选'));
    expect(result.riskHints, contains('近期跳过 2 次'));
    expect(result.riskHints, contains('缺少历史评分，先按标签和冷启动评分估计'));
  });

  test('debug trace reports filter reasons and ranks', () async {
    final foods = await db.select(db.foodItems).get();
    await CatalogRepository(db).updateFoodBlocked(foods.first.id, true);

    final trace = await service.debugTrace(RecommendationInput(maxBudget: 80));

    expect(trace.any((item) => item.rank == 1), isTrue);
    expect(
      trace.any(
        (item) =>
            item.candidate.foodItemId == foods.first.id &&
            item.filterReason == '黑名单',
      ),
      isTrue,
    );
  });

  test('failure advice suggests recovery actions', () async {
    final candidates = await service.loadCandidates(RecommendationInput());
    final catalog = CatalogRepository(db);
    for (final candidate in candidates) {
      if (candidate.targetType == 'food') {
        await catalog.updateFoodBlocked(candidate.id, true);
      } else {
        await catalog.updateRestaurantBlocked(candidate.id, true);
      }
    }

    final advice = await service.failureAdvice(
      RecommendationInput(maxBudget: 20, maxDistanceKm: 1),
    );

    expect(advice, isNotNull);
    expect(advice!.actions, contains('放宽预算'));
    expect(advice.actions, contains('导入附近餐厅'));
  });

  test('whyNot returns explicit trace for filtered candidate', () async {
    final food = (await db.select(db.foodItems).get()).first;
    await CatalogRepository(db).updateFoodBlocked(food.id, true);

    final trace = await service.whyNot(food.id, RecommendationInput());

    expect(trace, isNotNull);
    expect(trace!.passedHardFilter, isFalse);
    expect(trace.filterReason, '黑名单');
  });

  test('target preference signals influence candidate adjustment', () async {
    final food = (await db.select(db.foodItems).get()).first;
    await PreferenceRepository(db).updateTagWeightsFromFeedback(
      tags: const [],
      rating: 5,
      regret: false,
      foodItemId: food.id,
    );

    final candidates = await service.loadCandidates(RecommendationInput());
    final candidate = candidates.firstWhere((item) => item.id == food.id);

    expect(candidate.preferenceAdjustment, greaterThan(0));
  });

  test('recommend similar from history excludes the original target', () async {
    final result = (await service.recommend(RecommendationInput())).first;
    final recordId = await MealRecordRepository(
      db,
    ).createFromRecommendation(result: result, input: RecommendationInput());

    final similar = await service.recommendSimilarFromHistory(recordId);

    expect(
      similar.any((item) => item.candidate.id == result.candidate.id),
      isFalse,
    );
  });

  test(
    'third short-term rejection promotes candidate to low priority',
    () async {
      final foods = await db.select(db.foodItems).get();
      final food = foods.first;
      final repo = CatalogRepository(db);

      await repo.recordRejection(targetType: 'food', targetId: food.id);
      await repo.recordRejection(targetType: 'food', targetId: food.id);
      final result = await repo.recordRejection(
        targetType: 'food',
        targetId: food.id,
      );
      final updated = await (db.select(
        db.foodItems,
      )..where((tbl) => tbl.id.equals(food.id))).getSingle();

      expect(result.activeCount, 3);
      expect(result.promotedToLowPriority, isTrue);
      expect(updated.isLowPriority, isTrue);
    },
  );

  test('diversity adjuster avoids repeating same category when possible', () {
    const a = RecommendationCandidate(
      id: 'a',
      targetType: 'food',
      title: 'A',
      category: '面食',
      tags: ['面食'],
    );
    const b = RecommendationCandidate(
      id: 'b',
      targetType: 'food',
      title: 'B',
      category: '面食',
      tags: ['面食'],
    );
    const c = RecommendationCandidate(
      id: 'c',
      targetType: 'food',
      title: 'C',
      category: '米饭',
      tags: ['米饭'],
    );
    const breakdown = RecommendationScoreBreakdown(
      budgetScore: 1,
      distanceScore: 1,
      moodScore: 1,
      weatherScore: 1,
      historyRatingScore: 1,
      freshnessScore: 1,
    );

    final adjusted = const DiversityAdjuster().apply(const [
      RecommendationResult(
        candidate: a,
        score: 0.9,
        breakdown: breakdown,
        reason: '',
      ),
      RecommendationResult(
        candidate: b,
        score: 0.8,
        breakdown: breakdown,
        reason: '',
      ),
      RecommendationResult(
        candidate: c,
        score: 0.7,
        breakdown: breakdown,
        reason: '',
      ),
    ]);

    expect(adjusted.map((item) => item.candidate.id), ['a', 'c', 'b']);
  });
}
