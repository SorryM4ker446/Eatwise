import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/async_value_view.dart';
import '../../catalog/presentation/catalog_page.dart';
import '../../meal_record/presentation/history_page.dart';
import '../../shared/data/providers.dart';
import '../application/statistics_service.dart';

const _chartPalette = [
  Color(0xFF2F766D),
  Color(0xFFE9785F),
  Color(0xFF6D7FD3),
  Color(0xFFD9A441),
  Color(0xFF8B6FAD),
  Color(0xFF5E9A78),
];
const _ink = Color(0xFF1F2933);
const _mutedText = Color(0xFF64756E);
const _border = Color(0xFFDDE7E1);
const _muted = Color(0xFFF0F5F2);

final _statisticsPreferenceProvider = StreamProvider((ref) {
  return ref.watch(preferenceRepositoryProvider).watch();
});

class StatisticsPage extends ConsumerWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsValue = ref.watch(mealRecordsProvider);
    final restaurantsValue = ref.watch(restaurantsProvider);
    final foodsValue = ref.watch(foodItemsProvider);
    final preferencesValue = ref.watch(_statisticsPreferenceProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('统计报告')),
      body: AsyncValueView(
        value: recordsValue,
        data: (records) {
          final restaurants = restaurantsValue.value ?? const [];
          final foods = foodsValue.value ?? const [];
          final pref = preferencesValue.value;
          final summary = const StatisticsService().build(
            records,
            restaurants,
            foods,
            monthlyBudget: pref?.monthlyBudget,
          );
          if (records.isEmpty) {
            return const EmptyState(
              title: '还没有统计',
              subtitle: '完成几次用餐记录后，这里会显示消费和偏好。',
              icon: Icons.bar_chart_outlined,
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.65,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: [
                  _MetricCard(
                    title: '本周花费',
                    value: '${summary.weekCost} 元',
                    icon: Icons.calendar_view_week_outlined,
                    color: _chartPalette[0],
                  ),
                  _MetricCard(
                    title: '本月花费',
                    value: '${summary.monthCost} 元',
                    icon: Icons.account_balance_wallet_outlined,
                    color: _chartPalette[1],
                  ),
                  _MetricCard(
                    title: '平均每餐',
                    value: '${summary.averageCost.toStringAsFixed(0)} 元',
                    icon: Icons.payments_outlined,
                    color: _chartPalette[2],
                  ),
                  _MetricCard(
                    title: '重复率',
                    value: '${(summary.repeatRate * 100).toStringAsFixed(0)}%',
                    icon: Icons.repeat_outlined,
                    color: _chartPalette[3],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _InsightStrip(summary: summary),
              const SizedBox(height: 12),
              _ReportCard(summary: summary),
              const SizedBox(height: 12),
              _BudgetCard(summary: summary),
              const SizedBox(height: 12),
              _ChartCard(
                title: '消费热力',
                subtitle: '最近 35 天的用餐花费密度',
                child: _Heatmap(summary.heatmapCosts),
              ),
              const SizedBox(height: 12),
              _ChartCard(
                title: '每日花费',
                subtitle: '按用餐日期汇总支出',
                child: _CostLineChart(summary.dailyCosts),
              ),
              const SizedBox(height: 12),
              _ChartCard(
                title: '分类占比',
                subtitle: '看看最近吃得最多的类型',
                child: _CategoryPieChart(summary.categoryCounts),
              ),
              const SizedBox(height: 12),
              _ChartCard(
                title: '评分排行',
                subtitle: '优先保留满意度高的选择',
                child: _RatingBarChart(summary.ratingRanking),
              ),
              const SizedBox(height: 12),
              _ChartCard(
                title: '高频标签',
                subtitle: '从历史记录里沉淀口味偏好',
                child: _TagCloud(summary.tagCounts),
              ),
              const SizedBox(height: 12),
              _ChartCard(
                title: '踩雷记录',
                subtitle: '后续推荐会降低这些选择',
                child: _RegretList(summary.regretRanking),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '本地优先报告',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: _ink,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        summary.report,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: _mutedText,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryPieChart extends StatelessWidget {
  const _CategoryPieChart(this.counts);

  final Map<String, int> counts;

  @override
  Widget build(BuildContext context) {
    if (counts.isEmpty) return const _NoChartData('暂无分类数据');
    final total = counts.values.fold<int>(0, (sum, value) => sum + value);
    final entries = counts.entries.toList();
    return SizedBox(
      height: 210,
      child: Row(
        children: [
          Expanded(
            child: PieChart(
              PieChartData(
                centerSpaceRadius: 42,
                sectionsSpace: 3,
                sections: [
                  for (var i = 0; i < entries.length; i++)
                    PieChartSectionData(
                      value: entries[i].value.toDouble(),
                      title: entries.length <= 3
                          ? '${(entries[i].value / total * 100).toStringAsFixed(0)}%'
                          : '',
                      titleStyle: Theme.of(context).textTheme.labelSmall
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                      color: _chartPalette[i % _chartPalette.length],
                      radius: 62,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < entries.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: _chartPalette[i % _chartPalette.length],
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${entries[i].key} ${entries[i].value}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(color: _mutedText),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBarChart extends StatelessWidget {
  const _RatingBarChart(this.ratings);

  final Map<String, double> ratings;

  @override
  Widget build(BuildContext context) {
    final entries = ratings.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top = entries.take(5).toList();
    if (top.isEmpty) return const _NoChartData('暂无评分数据');
    return SizedBox(
      height: 220,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
        child: BarChart(
          BarChartData(
            maxY: 5,
            minY: 0,
            gridData: FlGridData(
              drawVerticalLine: false,
              getDrawingHorizontalLine: (value) =>
                  const FlLine(color: _border, strokeWidth: 1),
            ),
            borderData: FlBorderData(show: false),
            barGroups: [
              for (var i = 0; i < top.length; i++)
                BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: top[i].value,
                      width: 18,
                      color: _chartPalette[i % _chartPalette.length],
                      borderRadius: BorderRadius.circular(5),
                      backDrawRodData: BackgroundBarChartRodData(
                        show: true,
                        toY: 5,
                        color: _muted,
                      ),
                    ),
                  ],
                ),
            ],
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 42,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < 0 || index >= top.length) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: SizedBox(
                        width: 58,
                        child: Text(
                          top[index].key,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(
                            context,
                          ).textTheme.labelSmall?.copyWith(color: _mutedText),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TagCloud extends StatelessWidget {
  const _TagCloud(this.tags);

  final Map<String, int> tags;

  @override
  Widget build(BuildContext context) {
    final entries = tags.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (entries.isEmpty) return const _NoChartData('暂无标签数据');
    final maxCount = entries.first.value;
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: entries.take(16).map((entry) {
          final size = 12 + 5 * entry.value / maxCount;
          return Chip(
            label: Text(
              '${entry.key} ${entry.value}',
              style: TextStyle(fontSize: size, fontWeight: FontWeight.w700),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _RegretList extends StatelessWidget {
  const _RegretList(this.items);

  final Map<String, int> items;

  @override
  Widget build(BuildContext context) {
    final entries = items.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (entries.isEmpty) return const _NoChartData('暂无踩雷记录');
    return Column(
      children: entries.take(5).map((entry) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: _muted,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _border),
          ),
          child: ListTile(
            leading: const Icon(Icons.warning_amber_outlined),
            title: Text(entry.key),
            trailing: Text('${entry.value} 次'),
          ),
        );
      }).toList(),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 16, color: color),
                ),
                const Spacer(),
              ],
            ),
            const Spacer(),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: _mutedText),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}

class _CostLineChart extends StatelessWidget {
  const _CostLineChart(this.dailyCosts);

  final Map<DateTime, int> dailyCosts;

  @override
  Widget build(BuildContext context) {
    final days = dailyCosts.keys.toList()..sort();
    if (days.isEmpty) return const _NoChartData('暂无花费数据');
    final spots = <FlSpot>[];
    for (var i = 0; i < days.length; i++) {
      spots.add(FlSpot(i.toDouble(), dailyCosts[days[i]]!.toDouble()));
    }
    final maxCost = dailyCosts.values.fold<int>(
      0,
      (max, value) => value > max ? value : max,
    );
    return SizedBox(
      height: 220,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
        child: LineChart(
          LineChartData(
            minY: 0,
            maxY: maxCost <= 0 ? 10 : maxCost * 1.25,
            gridData: FlGridData(
              drawVerticalLine: false,
              getDrawingHorizontalLine: (value) =>
                  const FlLine(color: _border, strokeWidth: 1),
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 34,
                  getTitlesWidget: (value, meta) => Text(
                    value.toStringAsFixed(0),
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: _mutedText),
                  ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  interval: 1,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < 0 || index >= days.length) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        DateFormat('MM/dd').format(days[index]),
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(color: _mutedText),
                      ),
                    );
                  },
                ),
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                isCurved: true,
                barWidth: 2.5,
                dotData: FlDotData(
                  getDotPainter: (spot, percent, barData, index) =>
                      FlDotCirclePainter(
                        radius: 3,
                        color: _chartPalette.first,
                        strokeWidth: 2,
                        strokeColor: Colors.white,
                      ),
                ),
                color: _chartPalette.first,
                belowBarData: BarAreaData(
                  show: true,
                  color: const Color(0x202F766D),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: _mutedText),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _InsightStrip extends StatelessWidget {
  const _InsightStrip({required this.summary});

  final StatisticsSummary summary;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: _MiniInsight(label: '最常吃', value: summary.topCategory),
            ),
            Container(width: 1, height: 34, color: _border),
            Expanded(
              child: _MiniInsight(label: '最满意', value: summary.bestRated),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({required this.summary});

  final StatisticsSummary summary;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '周报与月报',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            _ReportLine(
              icon: Icons.calendar_view_week_outlined,
              text: summary.weeklyReport,
            ),
            const SizedBox(height: 8),
            _ReportLine(
              icon: Icons.calendar_month_outlined,
              text: summary.monthlyReport,
            ),
            const SizedBox(height: 8),
            for (final hint in summary.healthHints)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: _ReportLine(icon: Icons.eco_outlined, text: hint),
              ),
          ],
        ),
      ),
    );
  }
}

class _BudgetCard extends StatelessWidget {
  const _BudgetCard({required this.summary});

  final StatisticsSummary summary;

  @override
  Widget build(BuildContext context) {
    final budget = summary.monthlyBudget;
    final ratio = summary.budgetUsageRatio.clamp(0.0, 1.4);
    final label = switch (summary.budgetWarningLevel) {
      BudgetWarningLevel.none => budget == null ? '未设置预算' : '预算状态平稳',
      BudgetWarningLevel.watch => '预算接近上限',
      BudgetWarningLevel.overBudget => '本月已超预算',
      BudgetWarningLevel.projectedOverBudget => '预计月底会超预算',
    };
    final color = switch (summary.budgetWarningLevel) {
      BudgetWarningLevel.none => _chartPalette.first,
      BudgetWarningLevel.watch => _chartPalette[3],
      BudgetWarningLevel.overBudget => _chartPalette[1],
      BudgetWarningLevel.projectedOverBudget => _chartPalette[1],
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.savings_outlined, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: budget == null ? 0 : ratio.clamp(0.0, 1.0),
              color: color,
              backgroundColor: _muted,
            ),
            const SizedBox(height: 8),
            Text(
              budget == null
                  ? '在设置页填写本月餐饮预算后，这里会显示使用率和月底预测。'
                  : '已花 ${summary.monthCost} / $budget 元，预计月底 ${summary.projectedMonthCost} 元。',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: _mutedText),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportLine extends StatelessWidget {
  const _ReportLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: _mutedText),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: _mutedText, height: 1.35),
          ),
        ),
      ],
    );
  }
}

class _Heatmap extends StatelessWidget {
  const _Heatmap(this.costs);

  final Map<DateTime, int> costs;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final start = DateTime(
      today.year,
      today.month,
      today.day,
    ).subtract(const Duration(days: 34));
    final days = [for (var i = 0; i < 35; i++) start.add(Duration(days: i))];
    final maxCost = costs.values.fold<int>(
      0,
      (max, item) => item > max ? item : max,
    );
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final day in days)
          Tooltip(
            message:
                '${DateFormat('MM/dd').format(day)} · ${costs[_day(day)] ?? 0} 元',
            child: Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _heatColor(costs[_day(day)] ?? 0, maxCost),
                borderRadius: BorderRadius.circular(7),
                border: Border.all(color: _border),
              ),
              child: Text(
                '${day.day}',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: _ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }

  DateTime _day(DateTime value) => DateTime(value.year, value.month, value.day);

  Color _heatColor(int value, int maxCost) {
    if (value <= 0 || maxCost <= 0) return _muted;
    final opacity = (0.18 + value / maxCost * 0.58).clamp(0.18, 0.76);
    return _chartPalette.first.withValues(alpha: opacity);
  }
}

class _MiniInsight extends StatelessWidget {
  const _MiniInsight({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: _mutedText),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _NoChartData extends StatelessWidget {
  const _NoChartData(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: BoxDecoration(
        color: _muted,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _border),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: _mutedText),
      ),
    );
  }
}
