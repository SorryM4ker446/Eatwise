import 'package:collection/collection.dart';

import '../../shared/data/app_database.dart';

enum BudgetWarningLevel { none, watch, overBudget, projectedOverBudget }

class StatisticsSummary {
  const StatisticsSummary({
    required this.weekCost,
    required this.monthCost,
    required this.weekMealCount,
    required this.monthMealCount,
    required this.averageCost,
    required this.topCategory,
    required this.bestRated,
    required this.deliveryRatio,
    required this.repeatRate,
    required this.dailyCosts,
    required this.categoryCounts,
    required this.ratingRanking,
    required this.regretRanking,
    required this.tagCounts,
    required this.report,
    required this.weeklyReport,
    required this.monthlyReport,
    required this.monthlyBudget,
    required this.budgetUsageRatio,
    required this.projectedMonthCost,
    required this.budgetWarningLevel,
    required this.healthHints,
    required this.heatmapCosts,
  });

  final int weekCost;
  final int monthCost;
  final int weekMealCount;
  final int monthMealCount;
  final double averageCost;
  final String topCategory;
  final String bestRated;
  final double deliveryRatio;
  final double repeatRate;
  final Map<DateTime, int> dailyCosts;
  final Map<String, int> categoryCounts;
  final Map<String, double> ratingRanking;
  final Map<String, int> regretRanking;
  final Map<String, int> tagCounts;
  final String report;
  final String weeklyReport;
  final String monthlyReport;
  final int? monthlyBudget;
  final double budgetUsageRatio;
  final int projectedMonthCost;
  final BudgetWarningLevel budgetWarningLevel;
  final List<String> healthHints;
  final Map<DateTime, int> heatmapCosts;
}

class StatisticsService {
  const StatisticsService();

  StatisticsSummary build(
    List<MealRecordRow> records,
    List<RestaurantRow> restaurants,
    List<FoodItemRow> foods, {
    int? monthlyBudget,
    DateTime? now,
  }) {
    final today = now ?? DateTime.now();
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final monthStart = DateTime(today.year, today.month);
    final restaurantById = {for (final item in restaurants) item.id: item};
    final foodById = {for (final item in foods) item.id: item};

    final costs = records.map((e) => e.actualCost).whereType<int>().toList();
    final weekStartDay = DateTime(
      weekStart.year,
      weekStart.month,
      weekStart.day,
    );
    final weekRecords = records
        .where((e) => !e.mealTime.isBefore(weekStartDay))
        .toList();
    final monthRecords = records
        .where((e) => !e.mealTime.isBefore(monthStart))
        .toList();
    final weekCost = weekRecords.map((e) => e.actualCost ?? 0).sum;
    final monthCost = monthRecords.map((e) => e.actualCost ?? 0).sum;
    final categories = records
        .map(
          (e) => e.restaurantId == null
              ? null
              : restaurantById[e.restaurantId]?.category,
        )
        .whereType<String>()
        .toList();
    final categoryCounts = _counts(categories);
    final topCategory = _top(categories) ?? '暂无';
    final rated = records.where((e) => e.rating != null).toList()
      ..sort((a, b) => b.rating!.compareTo(a.rating!));
    final dailyCosts = <DateTime, int>{};
    final heatmapCosts = <DateTime, int>{};
    final tagCounts = <String, int>{};
    final ratingBuckets = <String, List<double>>{};
    final regretRanking = <String, int>{};
    for (final record in records) {
      final day = DateTime(
        record.mealTime.year,
        record.mealTime.month,
        record.mealTime.day,
      );
      dailyCosts[day] = (dailyCosts[day] ?? 0) + (record.actualCost ?? 0);
      if (!day.isBefore(
        DateTime(
          today.year,
          today.month,
          today.day,
        ).subtract(const Duration(days: 34)),
      )) {
        heatmapCosts[day] = (heatmapCosts[day] ?? 0) + (record.actualCost ?? 0);
      }
      final tags = <String>{};
      final restaurant = record.restaurantId == null
          ? null
          : restaurantById[record.restaurantId];
      final food = record.foodItemId == null
          ? null
          : foodById[record.foodItemId];
      if (restaurant != null) tags.addAll(decodeTags(restaurant.tagsJson));
      if (food != null) tags.addAll(decodeTags(food.tagsJson));
      for (final tag in tags) {
        tagCounts[tag] = (tagCounts[tag] ?? 0) + 1;
      }
      if (record.rating != null) {
        ratingBuckets.putIfAbsent(record.title, () => []).add(record.rating!);
      }
      if (record.regret) {
        regretRanking[record.title] = (regretRanking[record.title] ?? 0) + 1;
      }
    }
    final recent = records.take(7).map((e) => e.title).toList();
    final repeatRate = recent.isEmpty
        ? 0.0
        : 1 - recent.toSet().length / recent.length;
    final deliveryCount = records
        .where((e) => e.note?.contains('外卖') ?? false)
        .length;

    final ratingRanking = ratingBuckets.map(
      (key, value) => MapEntry(key, value.average),
    );
    final report =
        '本期记录 ${records.length} 餐，最高频分类是「$topCategory」，平均每餐 ${costs.isEmpty ? 0 : costs.average.toStringAsFixed(0)} 元。'
        '本月已花费 $monthCost 元，最近重复率 ${(repeatRate * 100).toStringAsFixed(0)}%。'
        '${regretRanking.isEmpty ? '暂时没有明显踩雷项。' : '需要避开的高频踩雷是「${regretRanking.entries.sorted((a, b) => b.value.compareTo(a.value)).first.key}」。'}';
    final daysInMonth = DateTime(today.year, today.month + 1, 0).day;
    final projectedMonthCost = today.day <= 0
        ? monthCost
        : (monthCost / today.day * daysInMonth).round();
    final budgetUsageRatio = monthlyBudget == null || monthlyBudget <= 0
        ? 0.0
        : monthCost / monthlyBudget;
    final budgetWarningLevel = _budgetLevel(
      monthCost: monthCost,
      projectedMonthCost: projectedMonthCost,
      monthlyBudget: monthlyBudget,
    );
    final healthHints = _healthHints(tagCounts, records.length);
    final weeklyReport =
        '本周记录 ${weekRecords.length} 餐，花费 $weekCost 元，平均每餐 ${weekRecords.isEmpty ? 0 : (weekCost / weekRecords.length).toStringAsFixed(0)} 元。';
    final monthlyReport =
        '本月记录 ${monthRecords.length} 餐，花费 $monthCost 元，预计月底约 $projectedMonthCost 元。';

    return StatisticsSummary(
      weekCost: weekCost,
      monthCost: monthCost,
      weekMealCount: weekRecords.length,
      monthMealCount: monthRecords.length,
      averageCost: costs.isEmpty ? 0 : costs.average,
      topCategory: topCategory,
      bestRated: rated.firstOrNull?.title ?? '暂无',
      deliveryRatio: records.isEmpty ? 0 : deliveryCount / records.length,
      repeatRate: repeatRate,
      dailyCosts: dailyCosts,
      categoryCounts: categoryCounts,
      ratingRanking: ratingRanking,
      regretRanking: regretRanking,
      tagCounts: tagCounts,
      report: report,
      weeklyReport: weeklyReport,
      monthlyReport: monthlyReport,
      monthlyBudget: monthlyBudget,
      budgetUsageRatio: budgetUsageRatio,
      projectedMonthCost: projectedMonthCost,
      budgetWarningLevel: budgetWarningLevel,
      healthHints: healthHints,
      heatmapCosts: heatmapCosts,
    );
  }

  BudgetWarningLevel _budgetLevel({
    required int monthCost,
    required int projectedMonthCost,
    required int? monthlyBudget,
  }) {
    if (monthlyBudget == null || monthlyBudget <= 0) {
      return BudgetWarningLevel.none;
    }
    if (monthCost > monthlyBudget) return BudgetWarningLevel.overBudget;
    if (projectedMonthCost > monthlyBudget) {
      return BudgetWarningLevel.projectedOverBudget;
    }
    if (monthCost / monthlyBudget >= 0.8) return BudgetWarningLevel.watch;
    return BudgetWarningLevel.none;
  }

  List<String> _healthHints(Map<String, int> tagCounts, int recordCount) {
    if (recordCount == 0) return const [];
    final hints = <String>[];
    int count(List<String> tags) =>
        tags.fold(0, (sum, tag) => sum + (tagCounts[tag] ?? 0));
    final heavy = count(['辣', '油腻', '炸', '甜', '饮品', '奶茶']);
    final light = count(['清淡', '减脂', '高蛋白', '健康', '自做']);
    if (heavy / recordCount >= 0.35) {
      hints.add('重口味或高负担标签偏多，可以穿插清淡和高蛋白选择。');
    }
    if (light > 0 && light >= heavy) {
      hints.add('清淡、健康或自做选择占比不错，继续保持。');
    }
    if (hints.isEmpty) hints.add('饮食结构暂时平稳，继续积累记录会更准确。');
    return hints;
  }

  Map<String, int> _counts(List<String> values) {
    final counts = <String, int>{};
    for (final value in values) {
      counts[value] = (counts[value] ?? 0) + 1;
    }
    return counts;
  }

  String? _top(List<String> values) {
    if (values.isEmpty) return null;
    final counts = <String, int>{};
    for (final value in values) {
      counts[value] = (counts[value] ?? 0) + 1;
    }
    return counts.entries
        .sorted((a, b) => b.value.compareTo(a.value))
        .first
        .key;
  }
}
