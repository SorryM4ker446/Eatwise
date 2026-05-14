import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/async_value_view.dart';
import '../../recommendation/application/recommendation_service.dart';
import '../../recommendation/domain/recommendation_models.dart';
import '../../recommendation/presentation/recommendation_result_page.dart';
import '../../shared/data/app_database.dart';
import '../../shared/data/providers.dart';
import '../../shared/data/repositories.dart';

final mealRecordsProvider = StreamProvider<List<MealRecordRow>>((ref) {
  return ref.watch(mealRecordRepositoryProvider).watchRecords();
});

class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  String _query = '';
  String _mealType = '全部';
  bool _onlyRegret = false;
  bool _onlyRated = false;
  bool _calendarMode = false;

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(mealRecordsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('用餐历史'),
        actions: [
          IconButton(
            tooltip: _calendarMode ? '列表视图' : '日历视图',
            onPressed: () => setState(() => _calendarMode = !_calendarMode),
            icon: Icon(
              _calendarMode
                  ? Icons.view_list_outlined
                  : Icons.calendar_month_outlined,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openManualSheet(),
        icon: const Icon(Icons.add),
        label: const Text('补录'),
      ),
      body: AsyncValueView(
        value: value,
        data: (records) {
          final filtered = records.where((item) {
            final hitQuery =
                _query.isEmpty ||
                item.title.contains(_query) ||
                (item.note?.contains(_query) ?? false) ||
                (item.mood?.contains(_query) ?? false);
            final hitMeal = _mealType == '全部' || item.mealType == _mealType;
            final hitRegret = !_onlyRegret || item.regret;
            final hitRated = !_onlyRated || item.rating != null;
            return hitQuery && hitMeal && hitRegret && hitRated;
          }).toList();
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Column(
                  children: [
                    TextField(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        labelText: '搜索菜名、备注或心情',
                      ),
                      onChanged: (value) => setState(() => _query = value),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _mealType,
                            decoration: const InputDecoration(labelText: '餐次'),
                            items: ['全部', '早餐', '午餐', '晚餐', '夜宵']
                                .map(
                                  (item) => DropdownMenuItem(
                                    value: item,
                                    child: Text(item),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _mealType = value ?? '全部'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilterChip(
                          label: const Text('后悔'),
                          selected: _onlyRegret,
                          onSelected: (value) =>
                              setState(() => _onlyRegret = value),
                        ),
                        const SizedBox(width: 8),
                        FilterChip(
                          label: const Text('已评分'),
                          selected: _onlyRated,
                          onSelected: (value) =>
                              setState(() => _onlyRated = value),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _calendarMode
                    ? _HistoryCalendar(
                        records: filtered,
                        onFeedback: (item) =>
                            context.push('/feedback/${item.id}'),
                        onSimilar: _recommendSimilar,
                      )
                    : filtered.isEmpty
                    ? const EmptyState(
                        title: '没有匹配记录',
                        subtitle: '调整筛选条件或先完成一次推荐。',
                        icon: Icons.history_outlined,
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        itemCount: filtered.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final item = filtered[index];
                          return Card(
                            child: ListTile(
                              title: Text(item.title),
                              subtitle: Text(
                                '${DateFormat('MM-dd HH:mm').format(item.mealTime)} · ${item.mealType}'
                                '${item.actualCost == null ? '' : ' · ${item.actualCost} 元'}'
                                '${item.rating == null ? '' : ' · ${item.rating!.toStringAsFixed(1)} 星'}'
                                '${item.note == null ? '' : ' · ${item.note}'}',
                              ),
                              leading: Icon(
                                item.regret
                                    ? Icons.sentiment_dissatisfied_outlined
                                    : Icons.restaurant_outlined,
                              ),
                              trailing: PopupMenuButton<String>(
                                onSelected: (value) {
                                  if (value == 'feedback') {
                                    context.push('/feedback/${item.id}');
                                  } else if (value == 'copy') {
                                    _openManualSheet(copyFrom: item);
                                  } else if (value == 'similar') {
                                    _recommendSimilar(item);
                                  }
                                },
                                itemBuilder: (context) => const [
                                  PopupMenuItem(
                                    value: 'feedback',
                                    child: Text('反馈'),
                                  ),
                                  PopupMenuItem(
                                    value: 'copy',
                                    child: Text('复制为新记录'),
                                  ),
                                  PopupMenuItem(
                                    value: 'similar',
                                    child: Text('推荐类似选项'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openManualSheet({MealRecordRow? copyFrom}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _ManualRecordSheet(copyFrom: copyFrom),
    );
  }

  Future<void> _recommendSimilar(MealRecordRow item) async {
    final results = await ref
        .read(recommendationServiceProvider)
        .recommendSimilarFromHistory(item.id);
    if (!mounted) return;
    if (results.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('暂时没有类似推荐。')));
      return;
    }
    context.push(
      '/recommendation-result',
      extra: RecommendationResultPayload(
        results: results,
        input: RecommendationInput(
          maxBudget: item.actualCost,
          mood: item.mood,
          weather: item.weather,
          mealMode: item.mealType,
        ),
      ),
    );
  }
}

class _HistoryCalendar extends StatelessWidget {
  const _HistoryCalendar({
    required this.records,
    required this.onFeedback,
    required this.onSimilar,
  });

  final List<MealRecordRow> records;
  final ValueChanged<MealRecordRow> onFeedback;
  final ValueChanged<MealRecordRow> onSimilar;

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return const EmptyState(title: '没有匹配记录', subtitle: '调整筛选条件或先完成一次推荐。');
    }
    final now = DateTime.now();
    final first = DateTime(now.year, now.month);
    final days = DateUtils.getDaysInMonth(now.year, now.month);
    final byDay = <int, List<MealRecordRow>>{};
    for (final record in records) {
      if (record.mealTime.year == now.year &&
          record.mealTime.month == now.month) {
        byDay.putIfAbsent(record.mealTime.day, () => []).add(record);
      }
    }
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.78,
      ),
      itemCount: first.weekday - 1 + days,
      itemBuilder: (context, index) {
        final day = index - (first.weekday - 2);
        if (day < 1 || day > days) return const SizedBox.shrink();
        final items = byDay[day] ?? const <MealRecordRow>[];
        final cost = items.fold<int>(
          0,
          (sum, item) => sum + (item.actualCost ?? 0),
        );
        final regret = items.any((item) => item.regret);
        return InkWell(
          onTap: items.isEmpty ? null : () => _showDay(context, day, items),
          borderRadius: BorderRadius.circular(8),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: items.isEmpty
                  ? Theme.of(context).colorScheme.surfaceContainerHighest
                  : regret
                  ? Theme.of(context).colorScheme.errorContainer
                  : Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('$day', style: Theme.of(context).textTheme.labelLarge),
                  const Spacer(),
                  if (items.isNotEmpty) Text('${items.length} 餐'),
                  if (cost > 0) Text('$cost 元'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showDay(BuildContext context, int day, List<MealRecordRow> items) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('$day 日记录', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...items.map(
            (item) => Card(
              child: ListTile(
                title: Text(item.title),
                subtitle: Text(
                  '${item.mealType}${item.rating == null ? '' : ' · ${item.rating!.toStringAsFixed(1)} 星'}',
                ),
                trailing: PopupMenuButton<String>(
                  onSelected: (value) {
                    Navigator.pop(context);
                    if (value == 'feedback') {
                      onFeedback(item);
                    } else {
                      onSimilar(item);
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'feedback', child: Text('反馈')),
                    PopupMenuItem(value: 'similar', child: Text('推荐类似')),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ManualRecordSheet extends ConsumerStatefulWidget {
  const _ManualRecordSheet({this.copyFrom});

  final MealRecordRow? copyFrom;

  @override
  ConsumerState<_ManualRecordSheet> createState() => _ManualRecordSheetState();
}

class _ManualRecordSheetState extends ConsumerState<_ManualRecordSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.copyFrom?.title ?? '');
  late final _cost = TextEditingController(
    text: widget.copyFrom?.actualCost?.toString() ?? '',
  );
  late final _rating = TextEditingController(
    text: widget.copyFrom?.rating?.toStringAsFixed(1) ?? '',
  );
  late final _mood = TextEditingController(text: widget.copyFrom?.mood ?? '');
  late final _weather = TextEditingController(
    text: widget.copyFrom?.weather ?? '',
  );
  late final _note = TextEditingController(text: widget.copyFrom?.note ?? '');
  late DateTime _mealTime = widget.copyFrom?.mealTime ?? DateTime.now();
  late String _mealType = widget.copyFrom?.mealType ?? mealTypeFor(_mealTime);
  late bool _regret = widget.copyFrom?.regret ?? false;
  late bool _willingAgain = widget.copyFrom?.willingAgain ?? true;

  @override
  void dispose() {
    _title.dispose();
    _cost.dispose();
    _rating.dispose();
    _mood.dispose();
    _weather.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.copyFrom == null ? '补录一餐' : '复制为新记录',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(labelText: '吃了什么'),
                validator: (value) =>
                    value == null || value.trim().isEmpty ? '必填' : null,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _cost,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: '金额'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _rating,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(labelText: '评分 1-5'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _mealType,
                      decoration: const InputDecoration(labelText: '餐次'),
                      items: ['早餐', '午餐', '晚餐', '夜宵']
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => _mealType = value ?? _mealType),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickDateTime,
                      icon: const Icon(Icons.event_outlined),
                      label: Text(DateFormat('MM-dd HH:mm').format(_mealTime)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _mood,
                decoration: const InputDecoration(labelText: '心情'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _weather,
                decoration: const InputDecoration(labelText: '天气'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _note,
                minLines: 2,
                maxLines: 4,
                decoration: const InputDecoration(labelText: '备注'),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('后悔这次选择'),
                value: _regret,
                onChanged: (value) => setState(() => _regret = value),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('下次还愿意吃'),
                value: _willingAgain,
                onChanged: (value) => setState(() => _willingAgain = value),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.save_outlined),
                label: const Text('保存记录'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _mealTime,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_mealTime),
    );
    if (time == null || !mounted) return;
    setState(() {
      _mealTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      _mealType = mealTypeFor(_mealTime);
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final rating = double.tryParse(_rating.text.trim());
    await ref
        .read(mealRecordRepositoryProvider)
        .createManual(
          title: _title.text.trim(),
          actualCost: int.tryParse(_cost.text.trim()),
          mealTime: _mealTime,
          mealType: _mealType,
          rating: rating?.clamp(1, 5).toDouble(),
          mood: _mood.text.trim().isEmpty ? null : _mood.text.trim(),
          weather: _weather.text.trim().isEmpty ? null : _weather.text.trim(),
          note: _note.text.trim().isEmpty ? null : _note.text.trim(),
          regret: _regret,
          willingAgain: _willingAgain,
        );
    if (mounted) Navigator.pop(context);
  }
}
