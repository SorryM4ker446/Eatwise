import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/opening_hours_service.dart';
import '../../../core/utils/geo.dart';
import '../../shared/data/app_database.dart';
import '../../shared/data/providers.dart';
import '../../shared/data/repositories.dart';
import '../domain/recommendation_models.dart';

final recommendationServiceProvider = Provider<RecommendationService>((ref) {
  return RecommendationService(ref.watch(appDatabaseProvider));
});

class RecommendationService {
  RecommendationService(this._db);

  final AppDatabase _db;
  final _random = Random();

  Future<List<RecommendationResult>> recommend(
    RecommendationInput input,
  ) async {
    final candidates = await loadCandidates(input);
    final filtered = HardFilter().apply(candidates, input);
    final scored = filtered
        .map((candidate) => SoftScorer(_random).score(candidate, input))
        .toList();
    scored.sort((a, b) => b.score.compareTo(a.score));
    final adjusted = DiversityAdjuster(
      profile: input.profile,
    ).apply(scored).take(10).toList();
    return const RecommendationComparisonBuilder().apply(adjusted, input);
  }

  Future<List<RecommendationDebugTrace>> debugTrace(
    RecommendationInput input,
  ) async {
    final candidates = await loadCandidates(input);
    final filter = const HardFilter();
    final scored = <RecommendationResult>[];
    final rejected = <RecommendationDebugTrace>[];
    for (final candidate in candidates) {
      final reason = filter.rejectionReason(candidate, input);
      if (reason != null) {
        rejected.add(
          RecommendationDebugTrace(
            candidate: candidate,
            passedHardFilter: false,
            filterReason: reason,
          ),
        );
        continue;
      }
      scored.add(SoftScorer(_random).score(candidate, input));
    }
    scored.sort((a, b) => b.score.compareTo(a.score));
    final adjusted = DiversityAdjuster(profile: input.profile).apply(scored);
    return [
      for (var index = 0; index < adjusted.length; index++)
        RecommendationDebugTrace(
          candidate: adjusted[index].candidate,
          passedHardFilter: true,
          score: adjusted[index].score,
          breakdown: adjusted[index].breakdown,
          penaltyReasons: adjusted[index].riskHints,
          rank: index + 1,
        ),
      ...rejected,
    ];
  }

  Future<RecommendationFailureAdvice?> failureAdvice(
    RecommendationInput input,
  ) async {
    final candidates = await loadCandidates(input);
    final filtered = const HardFilter().apply(candidates, input);
    if (filtered.isNotEmpty) return null;
    final actions = <String>[
      if (input.maxBudget != null) '放宽预算',
      if (input.maxDistanceKm != null) '扩大距离范围',
      if (input.restrictions.isNotEmpty) '检查忌口标签',
      '导入附近餐厅',
      '手动添加一个候选',
    ];
    return RecommendationFailureAdvice(title: '暂时没有可推荐候选', actions: actions);
  }

  Future<RecommendationDebugTrace?> whyNot(
    String candidateId,
    RecommendationInput input,
  ) async {
    final trace = await debugTrace(input);
    return trace.firstWhereOrNull((item) => item.candidate.id == candidateId);
  }

  Future<List<RecommendationResult>> recommendSimilarFromHistory(
    String recordId,
  ) async {
    final record = await (_db.select(
      _db.mealRecords,
    )..where((tbl) => tbl.id.equals(recordId))).getSingleOrNull();
    if (record == null) return const [];
    final input = RecommendationInput(
      maxBudget: record.actualCost == null
          ? null
          : (record.actualCost! * 1.25).round(),
      mood: record.mood,
      weather: record.weather,
      mealMode: record.mealType,
    );
    final results = await recommend(input);
    return results
        .where(
          (item) =>
              item.candidate.foodItemId != record.foodItemId &&
              item.candidate.restaurantId != record.restaurantId,
        )
        .toList();
  }

  Future<List<RecommendationCandidate>> loadCandidates(
    RecommendationInput input,
  ) async {
    final restaurants = await (_db.select(
      _db.restaurants,
    )..where((tbl) => tbl.deletedAt.isNull())).get();
    final foods = await (_db.select(
      _db.foodItems,
    )..where((tbl) => tbl.deletedAt.isNull())).get();
    final records = await (_db.select(
      _db.mealRecords,
    )..where((tbl) => tbl.deletedAt.isNull())).get();
    final pref =
        await (_db.select(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .getSingleOrNull();
    final tagWeights = decodeMap(pref?.tagWeightsJson ?? '{}');
    final signalAdjustments = await _signalAdjustments();
    final now = DateTime.now();
    final activeRejections =
        (await _db.select(_db.recommendationRejections).get())
            .where((item) => item.expiresAt.isAfter(now))
            .toList();
    final restaurantById = {for (final item in restaurants) item.id: item};
    const openingInterpreter = OpeningHoursInterpreter();
    final rejectionCount = <String, int>{};
    for (final rejection in activeRejections) {
      final key = '${rejection.targetType}:${rejection.targetId}';
      rejectionCount[key] = (rejectionCount[key] ?? 0) + 1;
    }
    final candidates = <RecommendationCandidate>[];

    for (final restaurant in restaurants) {
      final history = _historyFor(records, restaurantId: restaurant.id);
      final historyRating = _averageRating(history);
      candidates.add(
        RecommendationCandidate(
          id: restaurant.id,
          targetType: 'restaurant',
          restaurantId: restaurant.id,
          restaurantAddress: restaurant.address,
          title: restaurant.name,
          category: restaurant.category,
          price: restaurant.averagePrice,
          distanceKm: _candidateDistance(input, restaurant),
          averageRating: historyRating ?? restaurant.externalRating ?? 3.6,
          hasHistoryRating: historyRating != null,
          lastAteAt: history.firstOrNull?.mealTime,
          recentRegret: history.take(3).any((item) => item.regret),
          recentlyRejectedCount:
              rejectionCount['restaurant:${restaurant.id}'] ?? 0,
          tags: decodeTags(restaurant.tagsJson),
          supportedModes: decodeTags(restaurant.supportedModesJson),
          meituanShopId: restaurant.meituanShopId,
          meituanDeepLink: restaurant.meituanDeepLink,
          meituanWebUrl: restaurant.meituanWebUrl,
          meituanVerifiedAt: restaurant.meituanVerifiedAt,
          platformStatus: restaurant.platformStatus,
          imageUrl: restaurant.imageUrl,
          openingHoursJson: restaurant.openingHoursJson,
          openingStatus: openingInterpreter.statusFor(
            restaurant.openingHoursJson,
            input.currentTime,
          ),
          isBlocked: restaurant.isBlocked,
          isLowPriority: restaurant.isLowPriority,
          preferenceAdjustment:
              signalAdjustments['restaurant:${restaurant.id}'] ?? 0,
        ),
      );
    }

    for (final food in foods) {
      final restaurant = food.restaurantId == null
          ? null
          : restaurantById[food.restaurantId];
      final history = _historyFor(
        records,
        restaurantId: food.restaurantId,
        foodItemId: food.id,
      );
      final historyRating = _averageRating(history);
      final tags = {
        ...decodeTags(restaurant?.tagsJson ?? '[]'),
        ...decodeTags(food.tagsJson),
      }.toList();
      candidates.add(
        RecommendationCandidate(
          id: food.id,
          targetType: 'food',
          restaurantId: food.restaurantId,
          restaurantAddress: restaurant?.address,
          foodItemId: food.id,
          title: food.name,
          category: restaurant?.category ?? '菜品',
          price: food.price,
          distanceKm: restaurant == null
              ? null
              : _candidateDistance(input, restaurant),
          averageRating:
              historyRating ?? restaurant?.externalRating ?? food.averageRating,
          hasHistoryRating: historyRating != null,
          lastAteAt: history.firstOrNull?.mealTime,
          recentRegret: history.take(3).any((item) => item.regret),
          recentlyRejectedCount: rejectionCount['food:${food.id}'] ?? 0,
          tags: tags,
          restrictionTags: decodeTags(food.restrictionTagsJson),
          supportedModes: decodeTags(restaurant?.supportedModesJson ?? '[]'),
          meituanShopId: restaurant?.meituanShopId,
          meituanDeepLink: restaurant?.meituanDeepLink,
          meituanWebUrl: restaurant?.meituanWebUrl,
          meituanVerifiedAt: restaurant?.meituanVerifiedAt,
          platformStatus: restaurant?.platformStatus ?? 'unknown',
          imageUrl: food.imageUrl ?? restaurant?.imageUrl,
          openingHoursJson: restaurant?.openingHoursJson,
          openingStatus: openingInterpreter.statusFor(
            restaurant?.openingHoursJson,
            input.currentTime,
          ),
          isBlocked: food.isBlocked || (restaurant?.isBlocked ?? false),
          isLowPriority:
              food.isLowPriority || (restaurant?.isLowPriority ?? false),
          preferenceAdjustment:
              signalAdjustments['food:${food.id}'] ??
              signalAdjustments['restaurant:${food.restaurantId}'] ??
              0,
        ),
      );
    }

    return candidates.map((candidate) {
      final boostedTags = candidate.tags.where(tagWeights.containsKey).toList();
      final adjustment = boostedTags
          .fold<double>(0, (sum, tag) => sum + (tagWeights[tag] ?? 0))
          .clamp(-0.2, 0.25);
      final totalAdjustment = (candidate.preferenceAdjustment + adjustment)
          .clamp(-0.35, 0.35)
          .toDouble();
      if (boostedTags.isEmpty) return candidate;
      final weightedTags = [
        ...candidate.tags,
        for (final tag in boostedTags)
          if ((tagWeights[tag] ?? 0) > 0.2) tag,
      ];
      return RecommendationCandidate(
        id: candidate.id,
        targetType: candidate.targetType,
        restaurantId: candidate.restaurantId,
        restaurantAddress: candidate.restaurantAddress,
        foodItemId: candidate.foodItemId,
        title: candidate.title,
        category: candidate.category,
        price: candidate.price,
        distanceKm: candidate.distanceKm,
        averageRating: candidate.averageRating,
        hasHistoryRating: candidate.hasHistoryRating,
        lastAteAt: candidate.lastAteAt,
        recentRegret: candidate.recentRegret,
        recentlyRejectedCount: candidate.recentlyRejectedCount,
        tags: weightedTags,
        restrictionTags: candidate.restrictionTags,
        supportedModes: candidate.supportedModes,
        meituanShopId: candidate.meituanShopId,
        meituanDeepLink: candidate.meituanDeepLink,
        meituanWebUrl: candidate.meituanWebUrl,
        meituanVerifiedAt: candidate.meituanVerifiedAt,
        platformStatus: candidate.platformStatus,
        imageUrl: candidate.imageUrl,
        openingHoursJson: candidate.openingHoursJson,
        openingStatus: candidate.openingStatus,
        isBlocked: candidate.isBlocked,
        isLowPriority: candidate.isLowPriority,
        preferenceAdjustment: totalAdjustment,
      );
    }).toList();
  }

  Future<Map<String, double>> _signalAdjustments() async {
    final signals = await _db.select(_db.preferenceSignals).get();
    final totals = <String, double>{};
    for (final signal in signals) {
      if (signal.targetId == null) continue;
      final key = '${signal.targetType}:${signal.targetId}';
      totals[key] = ((totals[key] ?? 0) + signal.delta).clamp(-0.35, 0.35);
    }
    return totals;
  }

  List<MealRecordRow> _historyFor(
    List<MealRecordRow> records, {
    String? restaurantId,
    String? foodItemId,
  }) {
    final history = records.where((record) {
      if (foodItemId != null && record.foodItemId == foodItemId) return true;
      if (restaurantId != null && record.restaurantId == restaurantId) {
        return true;
      }
      return false;
    }).toList();
    history.sort((a, b) => b.mealTime.compareTo(a.mealTime));
    return history;
  }

  double? _averageRating(List<MealRecordRow> records) {
    final ratings = records.map((e) => e.rating).whereType<double>().toList();
    if (ratings.isEmpty) return null;
    return ratings.average;
  }

  double? _candidateDistance(RecommendationInput input, RestaurantRow row) {
    if (input.latitude == null ||
        input.longitude == null ||
        row.latitude == null ||
        row.longitude == null) {
      return null;
    }
    return distanceKm(
      fromLat: input.latitude!,
      fromLng: input.longitude!,
      toLat: row.latitude!,
      toLng: row.longitude!,
    );
  }
}

class HardFilter {
  const HardFilter();

  List<RecommendationCandidate> apply(
    List<RecommendationCandidate> candidates,
    RecommendationInput input,
  ) {
    return candidates.where((candidate) => passes(candidate, input)).toList();
  }

  bool passes(RecommendationCandidate candidate, RecommendationInput input) {
    return rejectionReason(candidate, input) == null;
  }

  String? rejectionReason(
    RecommendationCandidate candidate,
    RecommendationInput input,
  ) {
    if (candidate.isBlocked) return '黑名单';
    if (candidate.openingStatus == OpeningStatus.closed) return '已打烊';
    if (candidate.restrictionTags.any(input.restrictions.contains)) {
      return '命中忌口标签';
    }
    if (input.mealMode != '都可以' &&
        candidate.supportedModes.isNotEmpty &&
        !candidate.supportedModes.contains(input.mealMode)) {
      return '不支持当前餐次';
    }
    if (input.maxBudget != null &&
        candidate.price != null &&
        candidate.price! > input.maxBudget! * 1.35) {
      return '明显超出预算';
    }
    if (input.maxDistanceKm != null &&
        candidate.distanceKm != null &&
        candidate.distanceKm! > input.maxDistanceKm! * 1.35) {
      return '明显超出距离';
    }
    return null;
  }
}

class RecommendationWeights {
  const RecommendationWeights({
    required this.budget,
    required this.distance,
    required this.mood,
    required this.weather,
    required this.history,
    required this.freshness,
    required this.health,
  });

  final double budget;
  final double distance;
  final double mood;
  final double weather;
  final double history;
  final double freshness;
  final double health;

  static RecommendationWeights forProfile(RecommendationProfile profile) {
    return switch (profile) {
      RecommendationProfile.balanced => const RecommendationWeights(
        budget: 0.20,
        distance: 0.20,
        mood: 0.15,
        weather: 0.10,
        history: 0.25,
        freshness: 0.10,
        health: 0,
      ),
      RecommendationProfile.budgetFirst => const RecommendationWeights(
        budget: 0.38,
        distance: 0.16,
        mood: 0.10,
        weather: 0.06,
        history: 0.18,
        freshness: 0.08,
        health: 0.04,
      ),
      RecommendationProfile.distanceFirst => const RecommendationWeights(
        budget: 0.16,
        distance: 0.38,
        mood: 0.10,
        weather: 0.06,
        history: 0.18,
        freshness: 0.08,
        health: 0.04,
      ),
      RecommendationProfile.healthFirst => const RecommendationWeights(
        budget: 0.14,
        distance: 0.12,
        mood: 0.10,
        weather: 0.08,
        history: 0.18,
        freshness: 0.10,
        health: 0.28,
      ),
      RecommendationProfile.satisfactionFirst => const RecommendationWeights(
        budget: 0.14,
        distance: 0.12,
        mood: 0.10,
        weather: 0.06,
        history: 0.42,
        freshness: 0.10,
        health: 0.06,
      ),
      RecommendationProfile.noveltyFirst => const RecommendationWeights(
        budget: 0.14,
        distance: 0.12,
        mood: 0.10,
        weather: 0.06,
        history: 0.18,
        freshness: 0.34,
        health: 0.06,
      ),
    };
  }
}

class SoftScorer {
  SoftScorer([Random? random]) : _random = random ?? Random();

  final Random _random;
  final RecommendationReasonBuilder _reasonBuilder =
      const RecommendationReasonBuilder();

  RecommendationResult score(
    RecommendationCandidate candidate,
    RecommendationInput input,
  ) {
    final budget = input.profile == RecommendationProfile.budgetFirst
        ? _savingScore(candidate.price, input.maxBudget)
        : _budgetScore(candidate.price, input.maxBudget);
    final distance = _distanceScore(candidate.distanceKm, input.maxDistanceKm);
    final mood = _tagScore(candidate.tags, _moodTags(input.mood));
    final weather = _tagScore(candidate.tags, _weatherTags(input.weather));
    final history = (candidate.averageRating.clamp(1, 5) - 1) / 4;
    final health = _healthScore(candidate.tags);
    final freshness = _freshnessScore(
      candidate.lastAteAt,
      input.currentTime,
      candidate.recentRegret,
    );
    final weights = RecommendationWeights.forProfile(input.profile);

    final breakdown = RecommendationScoreBreakdown(
      budgetScore: budget,
      distanceScore: distance,
      moodScore: mood,
      weatherScore: weather,
      historyRatingScore: history,
      freshnessScore: freshness,
      healthScore: health,
    );
    final randomNudge = _random.nextDouble() * 0.025;
    final score =
        budget * weights.budget +
        distance * weights.distance +
        mood * weights.mood +
        weather * weights.weather +
        history * weights.history +
        freshness * weights.freshness +
        health * weights.health -
        candidate.recentlyRejectedCount * 0.08 -
        (candidate.isLowPriority ? 0.16 : 0) +
        candidate.preferenceAdjustment +
        randomNudge;

    return RecommendationResult(
      candidate: candidate,
      score: score.clamp(0, 1),
      breakdown: breakdown,
      reason: _reasonBuilder.reason(candidate, input, breakdown),
      riskHints: const RecommendationRiskBuilder().build(
        candidate,
        input,
        breakdown,
      ),
    );
  }

  double _budgetScore(int? price, int? budget) {
    if (price == null || budget == null || budget <= 0) return 0.72;
    if (price <= budget) {
      return 1 - ((budget - price).abs() / budget * 0.18).clamp(0, 0.18);
    }
    return (1 - ((price - budget) / budget)).clamp(0, 1);
  }

  double _savingScore(int? price, int? budget) {
    if (price == null || budget == null || budget <= 0) return 0.72;
    if (price <= budget) {
      return (1 - price / budget * 0.45).clamp(0.55, 1);
    }
    return (1 - ((price - budget) / budget) * 1.2).clamp(0, 0.45);
  }

  double _distanceScore(double? distance, double? maxDistance) {
    if (distance == null || maxDistance == null || maxDistance <= 0) return 0.7;
    if (distance <= maxDistance) {
      return (1 - distance / maxDistance * 0.55).clamp(0.45, 1);
    }
    return (1 - ((distance - maxDistance) / maxDistance)).clamp(0, 0.45);
  }

  double _tagScore(List<String> tags, List<String> preferred) {
    if (preferred.isEmpty) return 0.65;
    final matches = preferred.where(tags.contains).length;
    return (matches / preferred.length).clamp(0, 1);
  }

  double _healthScore(List<String> tags) {
    const positive = {'减脂', '高蛋白', '清淡', '自做', '健康', '沙拉'};
    const negative = {'辣', '油腻', '饮品', '甜', '奶茶', '炸'};
    final tagSet = tags.toSet();
    final positiveHits = tagSet.intersection(positive).length;
    final negativeHits = tagSet.intersection(negative).length;
    return (0.62 + positiveHits * 0.13 - negativeHits * 0.14).clamp(0, 1);
  }

  double _freshnessScore(DateTime? lastAteAt, DateTime now, bool recentRegret) {
    if (recentRegret) return 0.12;
    if (lastAteAt == null) return 0.9;
    final hours = now.difference(lastAteAt).inHours;
    if (hours < 24) return 0.08;
    if (hours < 72) return 0.35;
    if (hours < 168) return 0.65;
    return 0.95;
  }

  List<String> _moodTags(String? mood) {
    return switch (mood) {
      '想吃辣' => ['辣', '麻辣烫'],
      '想吃清淡' => ['清淡', '轻食'],
      '想吃热乎的' => ['热食', '汤', '面食'],
      '想省钱' => ['便宜', '自做', '快餐'],
      '想减脂' => ['减脂', '高蛋白', '清淡'],
      '心情差' => ['安慰食物', '热食', '甜'],
      _ => const [],
    };
  }

  List<String> _weatherTags(String? weather) {
    return switch (weather) {
      '下雨' => ['热食', '汤', '外卖'],
      '寒冷' => ['热食', '汤', '面食'],
      '炎热' => ['清淡', '轻食', '饮品'],
      '晴天' => ['堂食', '清淡'],
      '加班' => ['外卖', '快餐', '饱腹'],
      _ => const [],
    };
  }
}

class RecommendationReasonBuilder {
  const RecommendationReasonBuilder();

  String reason(
    RecommendationCandidate candidate,
    RecommendationInput input,
    RecommendationScoreBreakdown breakdown,
  ) {
    final parts = <String>[];
    if (input.weather != null) {
      parts.add(_weatherReason(input.weather!, breakdown.weatherScore));
    }
    if (input.maxBudget != null && candidate.price != null) {
      parts.add(
        candidate.price! <= input.maxBudget!
            ? '预计 ${candidate.price} 元，在你的预算内。'
            : '价格略高于预算，但综合匹配度还不错。',
      );
    }
    if (breakdown.historyRatingScore >= 0.72) {
      parts.add('你过去对类似选择评分较高。');
    } else if (candidate.averageRating >= 3.5) {
      parts.add('目前历史评分稳定，可以作为稳妥选择。');
    }
    if (candidate.lastAteAt == null) {
      parts.add('这是候选池里比较新鲜的选择。');
    } else if (DateTime.now().difference(candidate.lastAteAt!).inDays >= 7) {
      parts.add('最近一周没有重复吃它。');
    } else {
      parts.add('最近吃过，所以已降低新鲜度权重。');
    }
    return parts.where((part) => part.trim().isNotEmpty).join('');
  }

  String _weatherReason(String weather, double score) {
    if (score <= 0) return '已考虑今天的$weather场景。';
    return switch (weather) {
      '下雨' => '今天下雨，优先考虑近一点、热乎或适合外卖的选择。',
      '寒冷' => '天气偏冷，热食和汤面会更舒服。',
      '炎热' => '天气偏热，清淡轻食会更合适。',
      '加班' => '加班场景下，优先考虑快、稳、饱腹的选择。',
      _ => '天气不错，可以接受更灵活的选择。',
    };
  }
}

class RecommendationRiskBuilder {
  const RecommendationRiskBuilder();

  List<String> build(
    RecommendationCandidate candidate,
    RecommendationInput input,
    RecommendationScoreBreakdown breakdown,
  ) {
    final hints = <String>[];
    if (candidate.lastAteAt != null &&
        input.currentTime.difference(candidate.lastAteAt!).inDays < 7) {
      hints.add('最近吃过，已降低新鲜度');
    }
    if (input.maxBudget != null &&
        candidate.price != null &&
        candidate.price! > input.maxBudget!) {
      hints.add('预算略高');
    }
    if (input.maxDistanceKm != null &&
        candidate.distanceKm != null &&
        candidate.distanceKm! > input.maxDistanceKm!) {
      hints.add('距离略远');
    }
    if (candidate.isLowPriority) {
      hints.add('低优先级候选');
    }
    if (candidate.recentlyRejectedCount > 0) {
      hints.add('近期跳过 ${candidate.recentlyRejectedCount} 次');
    }
    if (!candidate.hasHistoryRating) {
      hints.add('缺少历史评分，先按标签和冷启动评分估计');
    }
    if (candidate.openingStatus == OpeningStatus.unknown &&
        candidate.openingHoursJson != null) {
      hints.add('营业状态未知');
    }
    if (input.profile == RecommendationProfile.healthFirst &&
        breakdown.healthScore < 0.5) {
      hints.add('健康匹配度偏低');
    }
    return hints;
  }
}

class RecommendationComparisonBuilder {
  const RecommendationComparisonBuilder();

  List<RecommendationResult> apply(
    List<RecommendationResult> results,
    RecommendationInput input,
  ) {
    if (results.isEmpty) return const [];
    final best = results.first;
    return results.map((item) {
      return item.copyWith(tradeoffSummary: _summary(item, best, input));
    }).toList();
  }

  String _summary(
    RecommendationResult item,
    RecommendationResult best,
    RecommendationInput input,
  ) {
    if (item.candidate.id == best.candidate.id) {
      return '综合匹配度最高，作为本次首选。';
    }
    final candidate = item.candidate;
    final first = best.candidate;
    final parts = <String>[];
    if (candidate.price != null && first.price != null) {
      if (candidate.price! < first.price!) {
        parts.add('更省钱');
      } else if (candidate.price! > first.price!) {
        parts.add('价格更高');
      }
    }
    if (candidate.distanceKm != null && first.distanceKm != null) {
      if (candidate.distanceKm! < first.distanceKm!) {
        parts.add('更近');
      } else if (candidate.distanceKm! > first.distanceKm!) {
        parts.add('更远');
      }
    }
    if (candidate.averageRating > first.averageRating + 0.2) {
      parts.add('历史评分更高');
    }
    if (item.riskHints.isNotEmpty) {
      parts.add(item.riskHints.first);
    }
    if (parts.isEmpty) {
      parts.add('综合分略低于首选');
    }
    return parts.take(2).join('，');
  }
}

class DiversityAdjuster {
  const DiversityAdjuster({this.profile = RecommendationProfile.balanced});

  final RecommendationProfile profile;

  List<RecommendationResult> apply(List<RecommendationResult> sorted) {
    final remaining = sorted.toList();
    final adjusted = <RecommendationResult>[];
    while (remaining.isNotEmpty) {
      if (adjusted.isEmpty) {
        adjusted.add(remaining.removeAt(0));
        continue;
      }
      final previous = adjusted.last.candidate;
      final diverseIndex = remaining.indexWhere(
        (item) => !_sameRecentKind(previous, item.candidate),
      );
      final shouldPreferDiverse =
          profile == RecommendationProfile.noveltyFirst && diverseIndex > 0;
      adjusted.add(
        remaining.removeAt(
          shouldPreferDiverse
              ? diverseIndex
              : (diverseIndex <= 0 ? 0 : diverseIndex),
        ),
      );
    }
    return adjusted;
  }

  bool _sameRecentKind(RecommendationCandidate a, RecommendationCandidate b) {
    if (a.restaurantId != null && a.restaurantId == b.restaurantId) return true;
    return a.category == b.category &&
        a.tags.toSet().intersection(b.tags.toSet()).isNotEmpty;
  }
}
