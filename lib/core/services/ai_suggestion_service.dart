import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/recommendation/domain/recommendation_models.dart';
import '../../features/shared/data/app_database.dart';
import '../../features/shared/data/providers.dart';

final aiSuggestionServiceProvider = Provider<AiSuggestionService>((ref) {
  return AiSuggestionService(ref.watch(appDatabaseProvider));
});

enum AiSuggestionKind {
  recommendationReason,
  tagSuggestion,
  weeklyReport,
  homeCooking,
}

class AiPrivacyScope {
  const AiPrivacyScope({
    this.allowRecommendationResult = true,
    this.allowTagSummary = true,
    this.allowWeeklyAggregate = false,
    this.allowPreciseLocation = false,
    this.allowFullHistory = false,
  });

  final bool allowRecommendationResult;
  final bool allowTagSummary;
  final bool allowWeeklyAggregate;
  final bool allowPreciseLocation;
  final bool allowFullHistory;
}

class AiGeneratedSuggestion {
  const AiGeneratedSuggestion({
    required this.kind,
    required this.content,
    required this.usedAi,
    required this.privacyScope,
  });

  final AiSuggestionKind kind;
  final String content;
  final bool usedAi;
  final AiPrivacyScope privacyScope;
}

class AiSuggestionService {
  const AiSuggestionService(this._db);

  final AppDatabase _db;

  Future<bool> get isEnabled async {
    final pref =
        await (_db.select(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .getSingleOrNull();
    return pref?.aiEnabled == true;
  }

  Future<AiGeneratedSuggestion> polishRecommendationReason(
    RecommendationResult result, {
    AiPrivacyScope privacyScope = const AiPrivacyScope(),
  }) async {
    final enabled = await isEnabled;
    final content = [
      result.reason,
      if (result.tradeoffSummary.isNotEmpty) result.tradeoffSummary,
      if (result.riskHints.isNotEmpty)
        '注意：${result.riskHints.take(2).join('，')}。',
    ].where((item) => item.trim().isNotEmpty).join('');
    return AiGeneratedSuggestion(
      kind: AiSuggestionKind.recommendationReason,
      content: enabled ? content : content,
      usedAi: false,
      privacyScope: privacyScope,
    );
  }

  AiGeneratedSuggestion suggestTags(
    String name, {
    AiPrivacyScope privacyScope = const AiPrivacyScope(),
  }) {
    final lower = name.toLowerCase();
    final tags = <String>{
      if (name.contains('辣') || lower.contains('hot')) '辣',
      if (name.contains('沙拉') || name.contains('轻')) '清淡',
      if (name.contains('鸡') || name.contains('牛')) '高蛋白',
      if (name.contains('面') || name.contains('粉')) '面食',
      if (name.contains('饭') || name.contains('盖浇')) '米饭',
    };
    return AiGeneratedSuggestion(
      kind: AiSuggestionKind.tagSuggestion,
      content: tags.isEmpty ? '建议先手动选择 1-2 个标签。' : tags.join(' '),
      usedAi: false,
      privacyScope: privacyScope,
    );
  }
}
