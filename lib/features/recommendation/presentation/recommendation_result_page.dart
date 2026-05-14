import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/services/external_merchant_link_service.dart';
import '../../../core/services/opening_hours_service.dart';
import '../../shared/data/providers.dart';
import '../../vote/application/vote_staging.dart';
import '../application/recommendation_service.dart';
import '../domain/recommendation_models.dart';

const _ink = Color(0xFF1F2933);
const _mutedText = Color(0xFF64756E);
const _primary = Color(0xFF2F766D);
const _primarySoft = Color(0xFFE4EFEA);

class RecommendationResultPayload {
  const RecommendationResultPayload({
    required this.results,
    required this.input,
  });

  final List<RecommendationResult> results;
  final RecommendationInput input;
}

class RecommendationResultPage extends ConsumerStatefulWidget {
  const RecommendationResultPage({super.key, required this.payload});

  final RecommendationResultPayload? payload;

  @override
  ConsumerState<RecommendationResultPage> createState() =>
      _RecommendationResultPageState();
}

class _RecommendationResultPageState
    extends ConsumerState<RecommendationResultPage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final payload = widget.payload;
    if (payload == null || payload.results.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('推荐结果')),
        body: const Center(child: Text('没有可展示的推荐结果。')),
      );
    }
    final result = payload.results[_index % payload.results.length];
    final candidate = result.candidate;
    return Scaffold(
      appBar: AppBar(title: const Text('推荐结果')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '本次最匹配',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (candidate.imageUrl != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        candidate.imageUrl!,
                        width: double.infinity,
                        height: 170,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const SizedBox.shrink(),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ] else ...[
                    _DefaultResultImage(category: candidate.category),
                    const SizedBox(height: 14),
                  ],
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          candidate.title,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: _ink,
                              ),
                        ),
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: _primarySoft,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          child: Text(
                            (result.score * 100).toStringAsFixed(0),
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  color: _primary,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        label: Text(
                          candidate.targetType == 'food' ? '菜品' : '餐厅',
                        ),
                      ),
                      if (candidate.price != null)
                        Chip(label: Text('${candidate.price} 元')),
                      if (candidate.distanceKm != null)
                        Chip(
                          label: Text(
                            '${candidate.distanceKm!.toStringAsFixed(1)} 公里',
                          ),
                        ),
                      Chip(
                        label: Text(
                          '综合 ${(result.score * 100).toStringAsFixed(0)}',
                        ),
                      ),
                      if (candidate.isLowPriority)
                        const Chip(label: Text('低优先级')),
                      if (candidate.openingStatus != OpeningStatus.open)
                        Chip(label: Text(candidate.openingStatus.label)),
                      ...candidate.tags
                          .take(6)
                          .map((tag) => Chip(label: Text(tag))),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    result.reason,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: _mutedText),
                  ),
                  if (result.riskHints.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: result.riskHints
                          .take(4)
                          .map(
                            (hint) => Chip(
                              avatar: const Icon(Icons.info_outline, size: 16),
                              label: Text(hint),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                  const SizedBox(height: 16),
                  _Breakdown(result: result),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => _showDebug(payload.input, candidate.id),
                    icon: const Icon(Icons.manage_search_outlined),
                    label: const Text('为什么推荐 / 没推荐'),
                  ),
                ],
              ),
            ),
          ),
          if (payload.results.length > 1) ...[
            const SizedBox(height: 16),
            Text(
              '备选方案',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            ...payload.results.take(3).map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: item.candidate.imageUrl == null
                        ? const Icon(Icons.restaurant_outlined)
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item.candidate.imageUrl!,
                              width: 42,
                              height: 42,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  const Icon(Icons.restaurant_outlined),
                            ),
                          ),
                    title: Text(item.candidate.title),
                    subtitle: Text(
                      [
                        item.candidate.category,
                        '综合 ${(item.score * 100).toStringAsFixed(0)}',
                        if (item.candidate.price != null)
                          '${item.candidate.price} 元',
                        if (item.candidate.distanceKm != null)
                          '${item.candidate.distanceKm!.toStringAsFixed(1)} 公里',
                        item.tradeoffSummary,
                      ].where((text) => text.isNotEmpty).join(' · '),
                    ),
                    trailing: item.candidate.id == candidate.id
                        ? const Icon(Icons.check_circle, color: _primary)
                        : null,
                    onTap: () =>
                        setState(() => _index = payload.results.indexOf(item)),
                  ),
                ),
              );
            }),
          ],
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _accept(result, payload.input),
            icon: const Icon(Icons.check_outlined),
            label: const Text('就吃这个'),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _index++),
                  icon: const Icon(Icons.shuffle_outlined),
                  label: const Text('换一个'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _stage(candidate),
                  icon: const Icon(Icons.how_to_vote_outlined),
                  label: const Text('加入投票'),
                ),
              ),
            ],
          ),
          if (candidate.restaurantId != null) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _openMeituan(candidate),
                icon: const Icon(Icons.open_in_new_outlined),
                label: Text(_meituanLabel(candidate)),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () => _skip(candidate),
                  icon: const Icon(Icons.schedule_outlined),
                  label: const Text('短期跳过'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextButton.icon(
                  onPressed: () => _lowPriority(candidate),
                  icon: const Icon(Icons.trending_down_outlined),
                  label: const Text('低优先级'),
                ),
              ),
            ],
          ),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: () => _block(candidate),
              icon: const Icon(Icons.block_outlined),
              label: const Text('加入黑名单'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _accept(
    RecommendationResult result,
    RecommendationInput input,
  ) async {
    final id = await ref
        .read(mealRecordRepositoryProvider)
        .createFromRecommendation(result: result, input: input);
    if (!mounted) return;
    context.push('/feedback/$id');
  }

  Future<void> _skip(RecommendationCandidate candidate) async {
    final rejection = await ref
        .read(catalogRepositoryProvider)
        .recordRejection(
          targetType: candidate.targetType,
          targetId: candidate.id,
        );
    if (!mounted) return;
    final message = rejection.promotedToLowPriority
        ? '「${candidate.title}」已连续跳过 ${rejection.activeCount} 次，已转为低优先级。'
        : '今天先不推荐「${candidate.title}」。';
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
    setState(() => _index++);
  }

  Future<void> _lowPriority(RecommendationCandidate candidate) async {
    final repo = ref.read(catalogRepositoryProvider);
    if (candidate.foodItemId != null) {
      await repo.updateFoodLowPriority(candidate.foodItemId!, true);
    } else if (candidate.restaurantId != null) {
      await repo.updateRestaurantLowPriority(candidate.restaurantId!, true);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('已降低「${candidate.title}」的推荐频率。')));
  }

  Future<void> _block(RecommendationCandidate candidate) async {
    final repo = ref.read(catalogRepositoryProvider);
    if (candidate.foodItemId != null) {
      await repo.updateFoodBlocked(candidate.foodItemId!, true);
    } else if (candidate.restaurantId != null) {
      await repo.updateRestaurantBlocked(candidate.restaurantId!, true);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('已将「${candidate.title}」加入黑名单。')));
  }

  void _stage(RecommendationCandidate candidate) {
    stageVoteCandidate(ref, candidate);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('已加入投票候选：${candidate.title}')));
  }

  Future<void> _openMeituan(RecommendationCandidate candidate) async {
    final ok = await ref
        .read(externalMerchantLinkServiceProvider)
        .openMeituan(
          name: candidate.title,
          address: candidate.restaurantAddress,
          meituanDeepLink: candidate.meituanDeepLink,
          meituanWebUrl: candidate.meituanWebUrl,
        );
    if (!mounted || ok) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('无法打开美团链接，请稍后再试。')));
  }

  String _meituanLabel(RecommendationCandidate candidate) {
    return candidate.meituanDeepLink != null || candidate.meituanWebUrl != null
        ? '打开美团详情'
        : '去美团搜索';
  }

  Future<void> _showDebug(
    RecommendationInput input,
    String selectedCandidateId,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => FutureBuilder<List<RecommendationDebugTrace>>(
        future: ref.read(recommendationServiceProvider).debugTrace(input),
        builder: (context, snapshot) {
          final traces = snapshot.data ?? const <RecommendationDebugTrace>[];
          return Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              MediaQuery.viewInsetsOf(context).bottom + 16,
            ),
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.72,
              child: _RecommendationDebugList(
                traces: traces,
                loading: snapshot.connectionState != ConnectionState.done,
                selectedCandidateId: selectedCandidateId,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RecommendationDebugList extends StatefulWidget {
  const _RecommendationDebugList({
    required this.traces,
    required this.loading,
    required this.selectedCandidateId,
  });

  final List<RecommendationDebugTrace> traces;
  final bool loading;
  final String selectedCandidateId;

  @override
  State<_RecommendationDebugList> createState() =>
      _RecommendationDebugListState();
}

class _RecommendationDebugListState extends State<_RecommendationDebugList> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final traces = widget.traces.where((trace) {
      return _query.isEmpty ||
          trace.candidate.title.contains(_query) ||
          trace.candidate.category.contains(_query) ||
          trace.candidate.tags.any((tag) => tag.contains(_query));
    }).toList();
    return ListView(
      children: [
        Text(
          '推荐调试',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        TextField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            labelText: '搜索候选',
          ),
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: 10),
        if (widget.loading) const LinearProgressIndicator(),
        if (!widget.loading && traces.isEmpty)
          const ListTile(title: Text('没有匹配候选')),
        ...traces.map((trace) {
          final selected = trace.candidate.id == widget.selectedCandidateId;
          return Card(
            color: selected
                ? Theme.of(context).colorScheme.primaryContainer
                : null,
            child: ExpansionTile(
              leading: Icon(
                trace.passedHardFilter
                    ? Icons.check_circle_outline
                    : Icons.filter_alt_off_outlined,
              ),
              title: Text(trace.candidate.title),
              subtitle: Text(
                trace.passedHardFilter
                    ? '排名 ${trace.rank ?? '-'} · 综合 ${((trace.score ?? 0) * 100).toStringAsFixed(0)}'
                    : '未推荐：${trace.filterReason}',
              ),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              children: [
                if (trace.breakdown != null) _DebugBreakdown(trace: trace),
                if (trace.penaltyReasons.isNotEmpty)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: trace.penaltyReasons
                          .map((item) => Chip(label: Text(item)))
                          .toList(),
                    ),
                  ),
                if (!trace.passedHardFilter)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(trace.filterReason ?? '未通过硬过滤'),
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _DebugBreakdown extends StatelessWidget {
  const _DebugBreakdown({required this.trace});

  final RecommendationDebugTrace trace;

  @override
  Widget build(BuildContext context) {
    final b = trace.breakdown!;
    final items = {
      '预算': b.budgetScore,
      '距离': b.distanceScore,
      '心情': b.moodScore,
      '天气': b.weatherScore,
      '历史': b.historyRatingScore,
      '新鲜度': b.freshnessScore,
      '健康': b.healthScore,
    };
    return Column(
      children: items.entries.map((entry) {
        return Row(
          children: [
            SizedBox(width: 56, child: Text(entry.key)),
            Expanded(child: LinearProgressIndicator(value: entry.value)),
            const SizedBox(width: 8),
            Text((entry.value * 100).toStringAsFixed(0)),
          ],
        );
      }).toList(),
    );
  }
}

class _DefaultResultImage extends StatelessWidget {
  const _DefaultResultImage({required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _primarySoft,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.restaurant_outlined, size: 36, color: _primary),
          const SizedBox(height: 8),
          Text(
            category,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: _ink,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _Breakdown extends StatelessWidget {
  const _Breakdown({required this.result});

  final RecommendationResult result;

  @override
  Widget build(BuildContext context) {
    final items = {
      '预算': result.breakdown.budgetScore,
      '距离': result.breakdown.distanceScore,
      '心情': result.breakdown.moodScore,
      '天气': result.breakdown.weatherScore,
      '历史': result.breakdown.historyRatingScore,
      '新鲜度': result.breakdown.freshnessScore,
    };
    return Column(
      children: items.entries.map((entry) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              SizedBox(
                width: 56,
                child: Text(
                  entry.key,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
              Expanded(
                child: LinearProgressIndicator(
                  value: entry.value.clamp(0, 1),
                  minHeight: 8,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                (entry.value * 100).toStringAsFixed(0),
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
