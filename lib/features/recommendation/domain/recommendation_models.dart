import '../../../core/services/opening_hours_service.dart';

enum RecommendationProfile {
  balanced,
  budgetFirst,
  distanceFirst,
  healthFirst,
  satisfactionFirst,
  noveltyFirst;

  static RecommendationProfile fromName(String value) {
    return RecommendationProfile.values.firstWhere(
      (item) => item.name == value,
      orElse: () => RecommendationProfile.balanced,
    );
  }

  String get label {
    return switch (this) {
      RecommendationProfile.balanced => '均衡',
      RecommendationProfile.budgetFirst => '省钱优先',
      RecommendationProfile.distanceFirst => '距离优先',
      RecommendationProfile.healthFirst => '健康优先',
      RecommendationProfile.satisfactionFirst => '满意优先',
      RecommendationProfile.noveltyFirst => '尝鲜优先',
    };
  }
}

class RecommendationInput {
  RecommendationInput({
    this.maxBudget,
    this.maxDistanceKm,
    this.mood,
    this.weather,
    this.mealMode = '都可以',
    this.restrictions = const [],
    DateTime? currentTime,
    this.latitude,
    this.longitude,
    this.profile = RecommendationProfile.balanced,
  }) : currentTime = currentTime ?? DateTime.now();

  final int? maxBudget;
  final double? maxDistanceKm;
  final String? mood;
  final String? weather;
  final String mealMode;
  final List<String> restrictions;
  final DateTime currentTime;
  final double? latitude;
  final double? longitude;
  final RecommendationProfile profile;
}

class RecommendationCandidate {
  const RecommendationCandidate({
    required this.id,
    required this.targetType,
    this.restaurantId,
    this.restaurantAddress,
    this.foodItemId,
    required this.title,
    required this.category,
    this.price,
    this.distanceKm,
    this.averageRating = 3.5,
    this.hasHistoryRating = false,
    this.lastAteAt,
    this.recentRegret = false,
    this.recentlyRejectedCount = 0,
    this.tags = const [],
    this.restrictionTags = const [],
    this.supportedModes = const [],
    this.meituanShopId,
    this.meituanDeepLink,
    this.meituanWebUrl,
    this.meituanVerifiedAt,
    this.platformStatus = 'unknown',
    this.imageUrl,
    this.openingHoursJson,
    this.openingStatus = OpeningStatus.unknown,
    this.isBlocked = false,
    this.isLowPriority = false,
    this.preferenceAdjustment = 0,
  });

  final String id;
  final String targetType;
  final String? restaurantId;
  final String? restaurantAddress;
  final String? foodItemId;
  final String title;
  final String category;
  final int? price;
  final double? distanceKm;
  final double averageRating;
  final bool hasHistoryRating;
  final DateTime? lastAteAt;
  final bool recentRegret;
  final int recentlyRejectedCount;
  final List<String> tags;
  final List<String> restrictionTags;
  final List<String> supportedModes;
  final String? meituanShopId;
  final String? meituanDeepLink;
  final String? meituanWebUrl;
  final DateTime? meituanVerifiedAt;
  final String platformStatus;
  final String? imageUrl;
  final String? openingHoursJson;
  final OpeningStatus openingStatus;
  final bool isBlocked;
  final bool isLowPriority;
  final double preferenceAdjustment;
}

class RecommendationScoreBreakdown {
  const RecommendationScoreBreakdown({
    required this.budgetScore,
    required this.distanceScore,
    required this.moodScore,
    required this.weatherScore,
    required this.historyRatingScore,
    required this.freshnessScore,
    this.healthScore = 0.65,
  });

  final double budgetScore;
  final double distanceScore;
  final double moodScore;
  final double weatherScore;
  final double historyRatingScore;
  final double freshnessScore;
  final double healthScore;
}

class RecommendationResult {
  const RecommendationResult({
    required this.candidate,
    required this.score,
    required this.breakdown,
    required this.reason,
    this.riskHints = const [],
    this.tradeoffSummary = '',
  });

  final RecommendationCandidate candidate;
  final double score;
  final RecommendationScoreBreakdown breakdown;
  final String reason;
  final List<String> riskHints;
  final String tradeoffSummary;

  RecommendationResult copyWith({
    RecommendationCandidate? candidate,
    double? score,
    RecommendationScoreBreakdown? breakdown,
    String? reason,
    List<String>? riskHints,
    String? tradeoffSummary,
  }) {
    return RecommendationResult(
      candidate: candidate ?? this.candidate,
      score: score ?? this.score,
      breakdown: breakdown ?? this.breakdown,
      reason: reason ?? this.reason,
      riskHints: riskHints ?? this.riskHints,
      tradeoffSummary: tradeoffSummary ?? this.tradeoffSummary,
    );
  }
}

class RecommendationDebugTrace {
  const RecommendationDebugTrace({
    required this.candidate,
    required this.passedHardFilter,
    this.filterReason,
    this.score,
    this.breakdown,
    this.penaltyReasons = const [],
    this.rank,
  });

  final RecommendationCandidate candidate;
  final bool passedHardFilter;
  final String? filterReason;
  final double? score;
  final RecommendationScoreBreakdown? breakdown;
  final List<String> penaltyReasons;
  final int? rank;
}

class PreferenceSignal {
  const PreferenceSignal({
    required this.targetType,
    this.targetId,
    this.tag,
    required this.delta,
    required this.reason,
    this.mealRecordId,
    required this.createdAt,
  });

  final String targetType;
  final String? targetId;
  final String? tag;
  final double delta;
  final String reason;
  final String? mealRecordId;
  final DateTime createdAt;
}

class RecommendationFailureAdvice {
  const RecommendationFailureAdvice({
    required this.title,
    required this.actions,
  });

  final String title;
  final List<String> actions;
}
