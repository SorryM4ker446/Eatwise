import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/data/app_database.dart';
import '../../shared/data/providers.dart';

final mealRecordByIdProvider = FutureProvider.family<MealRecordRow?, String>((
  ref,
  id,
) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(
    db.mealRecords,
  )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
});

class FeedbackPage extends ConsumerStatefulWidget {
  const FeedbackPage({super.key, required this.recordId});

  final String recordId;

  @override
  ConsumerState<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends ConsumerState<FeedbackPage> {
  double _rating = 4;
  bool _regret = false;
  bool _willingAgain = true;
  String _priceFeeling = '合适';
  String _tasteFeeling = '好吃';
  final _cost = TextEditingController();
  final _note = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final record = ref.watch(mealRecordByIdProvider(widget.recordId));
    return Scaffold(
      appBar: AppBar(title: const Text('饭后反馈')),
      body: record.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('加载失败：$error')),
        data: (item) {
          if (item == null) return const Center(child: Text('记录不存在'));
          _cost.text = _cost.text.isEmpty
              ? (item.actualCost?.toString() ?? '')
              : _cost.text;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                item.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Text('总体评分：${_rating.toStringAsFixed(1)} 星'),
              Slider(
                value: _rating,
                min: 1,
                max: 5,
                divisions: 8,
                label: _rating.toStringAsFixed(1),
                onChanged: (value) => setState(() => _rating = value),
              ),
              TextField(
                controller: _cost,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: '实际花费'),
              ),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: '便宜', label: Text('便宜')),
                  ButtonSegment(value: '合适', label: Text('合适')),
                  ButtonSegment(value: '偏贵', label: Text('偏贵')),
                ],
                selected: {_priceFeeling},
                onSelectionChanged: (value) =>
                    setState(() => _priceFeeling = value.first),
              ),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: '一般', label: Text('一般')),
                  ButtonSegment(value: '好吃', label: Text('好吃')),
                  ButtonSegment(value: '惊艳', label: Text('惊艳')),
                ],
                selected: {_tasteFeeling},
                onSelectionChanged: (value) =>
                    setState(() => _tasteFeeling = value.first),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('愿意再吃'),
                value: _willingAgain,
                onChanged: (value) => setState(() => _willingAgain = value),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('这次后悔了'),
                value: _regret,
                onChanged: (value) => setState(() => _regret = value),
              ),
              TextField(
                controller: _note,
                minLines: 3,
                maxLines: 5,
                decoration: const InputDecoration(labelText: '备注'),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: () => _save(item),
                icon: const Icon(Icons.save_outlined),
                label: const Text('保存反馈'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _save(MealRecordRow item) async {
    await ref
        .read(mealRecordRepositoryProvider)
        .updateFeedback(
          recordId: widget.recordId,
          rating: _rating,
          regret: _regret,
          willingAgain: _willingAgain,
          actualCost: int.tryParse(_cost.text),
          priceFeeling: _priceFeeling,
          tasteFeeling: _tasteFeeling,
          note: _note.text.trim().isEmpty ? null : _note.text.trim(),
        );
    final tags = await _tagsFor(item);
    await ref
        .read(preferenceRepositoryProvider)
        .updateTagWeightsFromFeedback(
          tags: tags,
          rating: _rating,
          regret: _regret,
          mealRecordId: item.id,
          restaurantId: item.restaurantId,
          foodItemId: item.foodItemId,
        );
    final catalog = ref.read(catalogRepositoryProvider);
    if (!_willingAgain) {
      if (item.foodItemId != null) {
        await catalog.updateFoodBlocked(item.foodItemId!, true);
      } else if (item.restaurantId != null) {
        await catalog.updateRestaurantBlocked(item.restaurantId!, true);
      }
    } else if (_regret || _rating <= 2.5) {
      if (item.foodItemId != null) {
        await catalog.updateFoodLowPriority(item.foodItemId!, true);
      } else if (item.restaurantId != null) {
        await catalog.updateRestaurantLowPriority(item.restaurantId!, true);
      }
    }
    if (mounted) Navigator.pop(context);
  }

  Future<List<String>> _tagsFor(MealRecordRow item) async {
    final db = ref.read(appDatabaseProvider);
    final tags = <String>{};
    if (item.restaurantId != null) {
      final restaurant = await (db.select(
        db.restaurants,
      )..where((tbl) => tbl.id.equals(item.restaurantId!))).getSingleOrNull();
      if (restaurant != null) tags.addAll(decodeTags(restaurant.tagsJson));
    }
    if (item.foodItemId != null) {
      final food = await (db.select(
        db.foodItems,
      )..where((tbl) => tbl.id.equals(item.foodItemId!))).getSingleOrNull();
      if (food != null) tags.addAll(decodeTags(food.tagsJson));
    }
    return tags.toList();
  }
}
