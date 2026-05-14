import 'package:eatable/features/shared/data/app_database.dart';
import 'package:eatable/features/statistics/application/statistics_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('statistics summary reports budget and health hints', () {
    final now = DateTime(2026, 5, 13, 12);
    final records = [
      MealRecordRow(
        id: '1',
        title: '麻辣烫',
        mealTime: DateTime(2026, 5, 12, 12),
        mealType: '午餐',
        actualCost: 80,
        rating: 4,
        regret: false,
        willingAgain: true,
        createdAt: now,
        updatedAt: now,
      ),
      MealRecordRow(
        id: '2',
        title: '炸鸡',
        mealTime: DateTime(2026, 5, 13, 12),
        mealType: '午餐',
        actualCost: 80,
        rating: 3,
        regret: false,
        willingAgain: true,
        createdAt: now,
        updatedAt: now,
      ),
    ];

    final summary = const StatisticsService().build(
      records,
      const [],
      const [],
      monthlyBudget: 200,
      now: now,
    );

    expect(summary.monthCost, 160);
    expect(summary.projectedMonthCost, greaterThan(200));
    expect(summary.budgetWarningLevel, BudgetWarningLevel.projectedOverBudget);
    expect(summary.heatmapCosts.length, 2);
    expect(summary.weeklyReport, contains('本周记录 2 餐'));
    expect(summary.healthHints, isNotEmpty);
  });
}
