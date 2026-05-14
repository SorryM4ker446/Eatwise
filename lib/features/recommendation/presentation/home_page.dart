import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/food_tags.dart';
import '../../../core/services/external_merchant_link_service.dart';
import '../../../core/services/opening_hours_service.dart';
import '../../../core/services/weather_service.dart';
import '../../shared/data/app_database.dart';
import '../../shared/data/providers.dart';
import '../../shared/data/repositories.dart';
import '../application/recommendation_service.dart';
import '../domain/recommendation_models.dart';
import 'recommendation_result_page.dart';

const _ink = Color(0xFF1F2933);
const _mutedText = Color(0xFF64756E);
const _surfaceTint = Color(0xFFF0F5F2);
const _border = Color(0xFFDDE7E1);
const _primary = Color(0xFF2F766D);
const _primarySoft = Color(0xFFE4EFEA);

final recentMealProvider = StreamProvider<MealRecordRow?>((ref) {
  return ref
      .watch(mealRecordRepositoryProvider)
      .watchRecords()
      .map((records) => records.isEmpty ? null : records.first);
});

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int? _budget = 50;
  double? _distance = 3;
  String _mealMode = '都可以';
  String? _mood = '想吃热乎的';
  String? _weather = '晴天';
  RecommendationProfile _profile = RecommendationProfile.balanced;
  final _restrictions = <String>{};
  List<RecommendationResult> _results = const [];
  int _resultIndex = 0;
  bool _loading = false;
  double? _lat;
  double? _lng;

  RecommendationResult? get _current =>
      _results.isEmpty ? null : _results[_resultIndex % _results.length];

  @override
  void initState() {
    super.initState();
    Future.microtask(_loadPreference);
  }

  @override
  Widget build(BuildContext context) {
    final current = _current;
    final recentMeal = ref.watch(recentMealProvider).value;
    final mealType = mealTypeFor(DateTime.now());
    final textTheme = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '今天吃什么',
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: _ink,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '用几个轻量条件，换一个不纠结的答案',
                        style: textTheme.bodySmall?.copyWith(color: _mutedText),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _StatusPill(
                            icon: Icons.wb_sunny_outlined,
                            label: _weather ?? '手动天气',
                          ),
                          _StatusPill(
                            icon: Icons.near_me_outlined,
                            label: _lat == null ? '手动距离' : '已启用定位',
                          ),
                          _StatusPill(
                            icon: Icons.payments_outlined,
                            label: '${_budget ?? '-'} 元预算',
                          ),
                          _StatusPill(
                            icon: Icons.schedule_outlined,
                            label: mealType,
                          ),
                          _StatusPill(
                            icon: Icons.history_outlined,
                            label: recentMeal == null
                                ? '暂无历史'
                                : '上次 ${recentMeal.title}',
                          ),
                          _StatusPill(
                            icon: Icons.tune_outlined,
                            label: _profile.label,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: '获取定位',
                  onPressed: _useLocation,
                  icon: const Icon(Icons.my_location_outlined),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _Section(
          title: '预算',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [20, 35, 50, 80, 120].map((value) {
              return _OptionButton(
                label: '$value 元内',
                selected: _budget == value,
                onTap: () => setState(() => _budget = value),
              );
            }).toList(),
          ),
        ),
        _Section(
          title: '距离',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [0.5, 1.0, 3.0, 5.0].map((value) {
              return _OptionButton(
                label: value < 1 ? '500 米' : '${value.toStringAsFixed(0)} 公里',
                selected: _distance == value,
                onTap: () => setState(() => _distance = value),
              );
            }).toList(),
          ),
        ),
        _Section(
          title: '推荐偏好',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: RecommendationProfile.values.map((profile) {
              return _OptionButton(
                label: profile.label,
                selected: _profile == profile,
                onTap: () => _setProfile(profile),
              );
            }).toList(),
          ),
        ),
        _Section(
          title: '用餐方式',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: mealModes.map((mode) {
              return _OptionButton(
                label: mode,
                selected: _mealMode == mode,
                onTap: () => setState(() => _mealMode = mode),
              );
            }).toList(),
          ),
        ),
        _Section(
          title: '心情和天气',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '想吃什么感觉',
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(color: _mutedText),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: moodOptions.map((mood) {
                  return _OptionButton(
                    label: mood,
                    selected: _mood == mood,
                    onTap: () =>
                        setState(() => _mood = _mood == mood ? null : mood),
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
              Text(
                '当前场景',
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(color: _mutedText),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: weatherOptions.map((weather) {
                  return _OptionButton(
                    label: weather,
                    selected: _weather == weather,
                    onTap: () => setState(
                      () => _weather = _weather == weather ? null : weather,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        _Section(
          title: '忌口',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: commonRestrictions.map((tag) {
              return _OptionButton(
                label: tag,
                selected: _restrictions.contains(tag),
                onTap: () => setState(() {
                  _restrictions.contains(tag)
                      ? _restrictions.remove(tag)
                      : _restrictions.add(tag);
                }),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 2),
        SizedBox(
          height: 48,
          child: FilledButton.icon(
            onPressed: _loading ? null : _decide,
            icon: _loading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.auto_awesome_outlined),
            label: const Text('帮我决定'),
          ),
        ),
        const SizedBox(height: 16),
        if (current == null)
          const _WelcomeCard()
        else
          _RecommendationCard(
            result: current,
            onAccept: () => _accept(current),
            onNext: _next,
            onBlock: () => _block(current),
            onOpenMeituan: current.candidate.restaurantId == null
                ? null
                : () => _openMeituan(current.candidate),
          ),
      ],
    );
  }

  Future<void> _decide() async {
    setState(() => _loading = true);
    final service = ref.read(recommendationServiceProvider);
    final results = await service.recommend(
      RecommendationInput(
        maxBudget: _budget,
        maxDistanceKm: _distance,
        mood: _mood,
        weather: _weather,
        mealMode: _mealMode,
        restrictions: _restrictions.toList(),
        latitude: _lat,
        longitude: _lng,
        profile: _profile,
      ),
    );
    setState(() {
      _results = results;
      _resultIndex = 0;
      _loading = false;
    });
    if (results.isEmpty && mounted) {
      final advice = await service.failureAdvice(
        RecommendationInput(
          maxBudget: _budget,
          maxDistanceKm: _distance,
          mood: _mood,
          weather: _weather,
          mealMode: _mealMode,
          restrictions: _restrictions.toList(),
          latitude: _lat,
          longitude: _lng,
          profile: _profile,
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            advice == null
                ? '没有符合条件的候选。'
                : '${advice.title}：${advice.actions.join('、')}',
          ),
        ),
      );
    } else if (mounted) {
      context.push(
        '/recommendation-result',
        extra: RecommendationResultPayload(
          results: results,
          input: RecommendationInput(
            maxBudget: _budget,
            maxDistanceKm: _distance,
            mood: _mood,
            weather: _weather,
            mealMode: _mealMode,
            restrictions: _restrictions.toList(),
            latitude: _lat,
            longitude: _lng,
            profile: _profile,
          ),
        ),
      );
    }
  }

  Future<void> _accept(RecommendationResult result) async {
    final id = await ref
        .read(mealRecordRepositoryProvider)
        .createFromRecommendation(
          result: result,
          input: RecommendationInput(
            maxBudget: _budget,
            maxDistanceKm: _distance,
            mood: _mood,
            weather: _weather,
            mealMode: _mealMode,
            restrictions: _restrictions.toList(),
            profile: _profile,
          ),
        );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('已记录，吃完可以补个评分。')));
    context.push('/feedback/$id');
  }

  Future<void> _block(RecommendationResult result) async {
    final candidate = result.candidate;
    final rejection = await ref
        .read(catalogRepositoryProvider)
        .recordRejection(
          targetType: candidate.targetType,
          targetId: candidate.id,
        );
    setState(
      () => _results = _results
          .where((item) => item.candidate.id != candidate.id)
          .toList(),
    );
    if (mounted) {
      final message = rejection.promotedToLowPriority
          ? '「${candidate.title}」已连续跳过 ${rejection.activeCount} 次，已转为低优先级。'
          : '已短期跳过「${candidate.title}」。';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _loadPreference() async {
    final pref = await ref.read(preferenceRepositoryProvider).get();
    if (!mounted) return;
    setState(() {
      _profile = RecommendationProfile.fromName(pref.recommendationProfile);
    });
  }

  Future<void> _setProfile(RecommendationProfile profile) async {
    setState(() => _profile = profile);
    await ref
        .read(preferenceRepositoryProvider)
        .save(recommendationProfile: profile.name);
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

  void _next() {
    if (_results.length <= 1) return;
    setState(() => _resultIndex++);
  }

  Future<void> _useLocation() async {
    final messenger = ScaffoldMessenger.of(context);
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      messenger.showSnackBar(
        const SnackBar(content: Text('定位服务未开启，仍可使用手动距离。')),
      );
      return;
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      messenger.showSnackBar(const SnackBar(content: Text('未授权定位，已保留手动距离模式。')));
      return;
    }
    final position = await Geolocator.getCurrentPosition();
    WeatherSnapshot? snapshot;
    try {
      snapshot = await ref
          .read(weatherServiceProvider)
          .fetchCurrent(
            latitude: position.latitude,
            longitude: position.longitude,
          );
      await ref
          .read(preferenceRepositoryProvider)
          .save(
            lastLatitude: position.latitude,
            lastLongitude: position.longitude,
            lastWeather: snapshot.weather,
          );
    } catch (_) {
      messenger.showSnackBar(const SnackBar(content: Text('已获取定位，天气接口暂时不可用。')));
    }
    setState(() {
      _lat = position.latitude;
      _lng = position.longitude;
      _weather = snapshot?.weather ?? _weather;
    });
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _surfaceTint,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: _primary),
            const SizedBox(width: 5),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: _ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionButton extends StatelessWidget {
  const _OptionButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? _primary : _ink;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 34),
      child: Material(
        color: selected ? _primarySoft : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: selected ? _primary : _border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: selected ? 12 : 14,
              vertical: 8,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected) ...[
                  Icon(Icons.check, size: 16, color: foreground),
                  const SizedBox(width: 7),
                ],
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _primarySoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.auto_awesome_outlined,
                size: 20,
                color: _primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '30 秒内决定一餐',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: _ink,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '设置这次用餐的约束，EatWise 会结合历史评分、新鲜度和场景给出可解释推荐。',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: _mutedText),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({
    required this.result,
    required this.onAccept,
    required this.onNext,
    required this.onBlock,
    this.onOpenMeituan,
  });

  final RecommendationResult result;
  final VoidCallback onAccept;
  final VoidCallback onNext;
  final VoidCallback onBlock;
  final VoidCallback? onOpenMeituan;

  @override
  Widget build(BuildContext context) {
    final candidate = result.candidate;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (candidate.imageUrl != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  candidate.imageUrl!,
                  width: double.infinity,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: 12),
            ] else ...[
              _DefaultFoodImage(category: candidate.category),
              const SizedBox(height: 12),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    candidate.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: _ink,
                    ),
                  ),
                ),
                _ScoreBadge(score: result.score),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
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
                    '评分 ${candidate.averageRating.toStringAsFixed(1)}',
                  ),
                ),
                Chip(label: Text(candidate.category)),
                if (candidate.openingStatus != OpeningStatus.open)
                  Chip(label: Text(candidate.openingStatus.label)),
                ...candidate.tags.take(4).map((tag) => Chip(label: Text(tag))),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              result.reason,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: _mutedText),
            ),
            if (result.riskHints.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: result.riskHints
                    .take(3)
                    .map((hint) => Chip(label: Text(hint)))
                    .toList(),
              ),
            ],
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: result.score.clamp(0, 1),
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onAccept,
                    icon: const Icon(Icons.check_outlined),
                    label: const Text('就吃这个'),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  tooltip: '换一个',
                  onPressed: onNext,
                  icon: const Icon(Icons.shuffle_outlined),
                ),
                IconButton.filledTonal(
                  tooltip: '短期跳过',
                  onPressed: onBlock,
                  icon: const Icon(Icons.schedule_outlined),
                ),
              ],
            ),
            if (onOpenMeituan != null) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onOpenMeituan,
                  icon: const Icon(Icons.open_in_new_outlined),
                  label: Text(
                    candidate.meituanDeepLink != null ||
                            candidate.meituanWebUrl != null
                        ? '打开美团详情'
                        : '去美团搜索',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DefaultFoodImage extends StatelessWidget {
  const _DefaultFoodImage({required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 118,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _surfaceTint,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.restaurant_outlined, color: _primary, size: 32),
          const SizedBox(height: 6),
          Text(
            category,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: _ink,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreBadge extends StatelessWidget {
  const _ScoreBadge({required this.score});

  final double score;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text(
          (score * 100).toStringAsFixed(0),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
