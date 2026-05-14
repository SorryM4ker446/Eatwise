import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/constants/food_tags.dart';
import '../../../core/services/external_merchant_link_service.dart';
import '../../../core/services/opening_hours_service.dart';
import '../../../core/services/place_search_service.dart';
import '../../../core/widgets/async_value_view.dart';
import '../application/quick_add_parser.dart';
import '../../shared/data/app_database.dart';
import '../../shared/data/providers.dart';
import '../../shared/data/repositories.dart';

final restaurantsProvider = StreamProvider<List<RestaurantRow>>((ref) {
  return ref.watch(catalogRepositoryProvider).watchRestaurants();
});

final foodItemsProvider = StreamProvider<List<FoodItemRow>>((ref) {
  return ref.watch(catalogRepositoryProvider).watchFoodItems();
});

final customTagsProvider = StreamProvider<List<String>>((ref) {
  return ref
      .watch(preferenceRepositoryProvider)
      .watch()
      .map((pref) => decodeTags(pref.customTagsJson));
});

class CatalogPage extends ConsumerStatefulWidget {
  const CatalogPage({super.key});

  @override
  ConsumerState<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends ConsumerState<CatalogPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: 2,
    vsync: this,
  );

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('餐厅与菜品'),
        actions: [
          IconButton(
            tooltip: '快速添加',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => _QuickAddSheet(
                target: _tabController.index == 0
                    ? QuickAddTarget.restaurant
                    : QuickAddTarget.food,
              ),
            ),
            icon: const Icon(Icons.playlist_add_outlined),
          ),
          IconButton(
            tooltip: '标签管理',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => const _TagManagerSheet(),
            ),
            icon: const Icon(Icons.sell_outlined),
          ),
          IconButton(
            tooltip: '高德附近导入',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => const _PlaceImportSheet(),
            ),
            icon: const Icon(Icons.travel_explore_outlined),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '餐厅'),
            Tab(text: '菜品'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          if (_tabController.index == 0) {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => const _RestaurantForm(),
            );
          } else {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => const _FoodForm(),
            );
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('添加'),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [_RestaurantList(), _FoodList()],
      ),
    );
  }
}

class _RestaurantList extends ConsumerStatefulWidget {
  const _RestaurantList();

  @override
  ConsumerState<_RestaurantList> createState() => _RestaurantListState();
}

class _RestaurantListState extends ConsumerState<_RestaurantList> {
  String _query = '';
  String _category = '全部';
  bool _showBlocked = true;
  bool _showLowPriority = true;

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(restaurantsProvider);
    return AsyncValueView(
      value: value,
      data: (items) {
        final categories = ['全部', ...items.map((e) => e.category).toSet()];
        final filtered = items.where((item) {
          final tags = decodeTags(item.tagsJson);
          final hitQuery =
              _query.isEmpty ||
              item.name.contains(_query) ||
              item.category.contains(_query) ||
              tags.any((tag) => tag.contains(_query));
          final hitCategory = _category == '全部' || item.category == _category;
          final hitBlocked = _showBlocked || !item.isBlocked;
          final hitLow = _showLowPriority || !item.isLowPriority;
          return hitQuery && hitCategory && hitBlocked && hitLow;
        }).toList();
        return Column(
          children: [
            _CatalogFilters(
              query: _query,
              category: _category,
              categories: categories,
              showBlocked: _showBlocked,
              showLowPriority: _showLowPriority,
              onQueryChanged: (value) => setState(() => _query = value),
              onCategoryChanged: (value) => setState(() => _category = value),
              onShowBlockedChanged: (value) =>
                  setState(() => _showBlocked = value),
              onShowLowPriorityChanged: (value) =>
                  setState(() => _showLowPriority = value),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? const EmptyState(title: '没有匹配的餐厅', subtitle: '调整筛选条件或新增餐厅。')
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                      itemCount: filtered.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return Card(
                          child: ListTile(
                            title: Text(item.name),
                            subtitle: Text(
                              '${item.category} · ${item.averagePrice ?? '-'} 元 · ${decodeTags(item.tagsJson).join('、')}'
                              '${item.isLowPriority ? ' · 低优先级' : ''}',
                            ),
                            leading: _CatalogAvatar(
                              imageUrl: item.imageUrl,
                              icon: item.isBlocked
                                  ? Icons.block
                                  : Icons.storefront_outlined,
                            ),
                            onTap: () => showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (_) => _RestaurantForm(existing: item),
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) =>
                                  _handleRestaurantAction(value, item),
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'meituan',
                                  child: Text('去美团查看'),
                                ),
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Text('编辑'),
                                ),
                                PopupMenuItem(
                                  value: 'low',
                                  child: Text(
                                    item.isLowPriority ? '取消低优先级' : '设为低优先级',
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'block',
                                  child: Text(
                                    item.isBlocked ? '恢复推荐' : '加入黑名单',
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Text('删除'),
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
    );
  }

  Future<void> _handleRestaurantAction(
    String action,
    RestaurantRow item,
  ) async {
    final repo = ref.read(catalogRepositoryProvider);
    switch (action) {
      case 'meituan':
        await _openMeituan(item);
      case 'edit':
        if (!mounted) return;
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => _RestaurantForm(existing: item),
        );
      case 'low':
        await repo.updateRestaurantLowPriority(item.id, !item.isLowPriority);
      case 'block':
        await repo.updateRestaurantBlocked(item.id, !item.isBlocked);
      case 'delete':
        if (!mounted) return;
        final ok = await _confirmDelete(context, item.name);
        if (ok) await repo.deleteRestaurant(item.id);
    }
  }

  Future<void> _openMeituan(RestaurantRow item) async {
    final ok = await ref
        .read(externalMerchantLinkServiceProvider)
        .openMeituan(
          name: item.name,
          address: item.address,
          meituanDeepLink: item.meituanDeepLink,
          meituanWebUrl: item.meituanWebUrl,
        );
    if (!mounted || ok) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('无法打开美团链接，请稍后再试。')));
  }
}

class _FoodList extends ConsumerStatefulWidget {
  const _FoodList();

  @override
  ConsumerState<_FoodList> createState() => _FoodListState();
}

class _FoodListState extends ConsumerState<_FoodList> {
  String _query = '';
  String _category = '全部';
  bool _showBlocked = true;
  bool _showLowPriority = true;

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(foodItemsProvider);
    final restaurants =
        ref.watch(restaurantsProvider).value ?? const <RestaurantRow>[];
    final restaurantById = {for (final item in restaurants) item.id: item};
    return AsyncValueView(
      value: value,
      data: (items) {
        final categories = [
          '全部',
          ...items
              .map((e) => restaurantById[e.restaurantId]?.category ?? '未绑定')
              .toSet(),
        ];
        final filtered = items.where((item) {
          final restaurant = restaurantById[item.restaurantId];
          final tags = decodeTags(item.tagsJson);
          final category = restaurant?.category ?? '未绑定';
          final hitQuery =
              _query.isEmpty ||
              item.name.contains(_query) ||
              (restaurant?.name.contains(_query) ?? false) ||
              tags.any((tag) => tag.contains(_query));
          final hitCategory = _category == '全部' || category == _category;
          final hitBlocked = _showBlocked || !item.isBlocked;
          final hitLow = _showLowPriority || !item.isLowPriority;
          return hitQuery && hitCategory && hitBlocked && hitLow;
        }).toList();
        return Column(
          children: [
            _CatalogFilters(
              query: _query,
              category: _category,
              categories: categories,
              showBlocked: _showBlocked,
              showLowPriority: _showLowPriority,
              onQueryChanged: (value) => setState(() => _query = value),
              onCategoryChanged: (value) => setState(() => _category = value),
              onShowBlockedChanged: (value) =>
                  setState(() => _showBlocked = value),
              onShowLowPriorityChanged: (value) =>
                  setState(() => _showLowPriority = value),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? const EmptyState(title: '没有匹配的菜品', subtitle: '调整筛选条件或新增菜品。')
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                      itemCount: filtered.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        final restaurant = restaurantById[item.restaurantId];
                        return Card(
                          child: ListTile(
                            title: Text(item.name),
                            subtitle: Text(
                              '${item.price} 元 · ${restaurant?.name ?? '未绑定餐厅'} · ${decodeTags(item.tagsJson).join('、')}'
                              '${item.isLowPriority ? ' · 低优先级' : ''}',
                            ),
                            leading: _CatalogAvatar(
                              imageUrl: item.imageUrl ?? restaurant?.imageUrl,
                              icon: item.isBlocked
                                  ? Icons.block
                                  : Icons.ramen_dining_outlined,
                            ),
                            onTap: () => showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (_) => _FoodForm(existing: item),
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) =>
                                  _handleFoodAction(value, item),
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Text('编辑'),
                                ),
                                PopupMenuItem(
                                  value: 'low',
                                  child: Text(
                                    item.isLowPriority ? '取消低优先级' : '设为低优先级',
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'block',
                                  child: Text(
                                    item.isBlocked ? '恢复推荐' : '加入黑名单',
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Text('删除'),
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
    );
  }

  Future<void> _handleFoodAction(String action, FoodItemRow item) async {
    final repo = ref.read(catalogRepositoryProvider);
    switch (action) {
      case 'edit':
        if (!mounted) return;
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => _FoodForm(existing: item),
        );
      case 'low':
        await repo.updateFoodLowPriority(item.id, !item.isLowPriority);
      case 'block':
        await repo.updateFoodBlocked(item.id, !item.isBlocked);
      case 'delete':
        if (!mounted) return;
        final ok = await _confirmDelete(context, item.name);
        if (ok) await repo.deleteFoodItem(item.id);
    }
  }
}

class _CatalogFilters extends StatelessWidget {
  const _CatalogFilters({
    required this.query,
    required this.category,
    required this.categories,
    required this.showBlocked,
    required this.showLowPriority,
    required this.onQueryChanged,
    required this.onCategoryChanged,
    required this.onShowBlockedChanged,
    required this.onShowLowPriorityChanged,
  });

  final String query;
  final String category;
  final List<String> categories;
  final bool showBlocked;
  final bool showLowPriority;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<bool> onShowBlockedChanged;
  final ValueChanged<bool> onShowLowPriorityChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  labelText: '搜索名称、分类或标签',
                ),
                onChanged: onQueryChanged,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: category,
                decoration: const InputDecoration(labelText: '分类'),
                items: categories
                    .map(
                      (item) =>
                          DropdownMenuItem(value: item, child: Text(item)),
                    )
                    .toList(),
                onChanged: (value) => onCategoryChanged(value ?? '全部'),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('显示黑名单'),
                      selected: showBlocked,
                      onSelected: onShowBlockedChanged,
                    ),
                    FilterChip(
                      label: const Text('显示低优先'),
                      selected: showLowPriority,
                      onSelected: onShowLowPriorityChanged,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RestaurantForm extends ConsumerStatefulWidget {
  const _RestaurantForm({this.existing});

  final RestaurantRow? existing;

  @override
  ConsumerState<_RestaurantForm> createState() => _RestaurantFormState();
}

class _RestaurantFormState extends ConsumerState<_RestaurantForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _category = TextEditingController(
    text: widget.existing?.category ?? '快餐',
  );
  late final _price = TextEditingController(
    text: widget.existing?.averagePrice?.toString() ?? '30',
  );
  late final _address = TextEditingController(
    text: widget.existing?.address ?? '',
  );
  late final _latitude = TextEditingController(
    text: widget.existing?.latitude?.toString() ?? '',
  );
  late final _longitude = TextEditingController(
    text: widget.existing?.longitude?.toString() ?? '',
  );
  late final _imageUrl = TextEditingController(
    text: widget.existing?.imageUrl ?? '',
  );
  late final _tags = decodeTags(widget.existing?.tagsJson ?? '[]').toSet();
  late final _modes =
      decodeTags(widget.existing?.supportedModesJson ?? '[]').toSet().isEmpty
      ? <String>{'堂食', '外卖'}
      : decodeTags(widget.existing?.supportedModesJson ?? '[]').toSet();
  late bool _isBlocked = widget.existing?.isBlocked ?? false;
  late bool _isLowPriority = widget.existing?.isLowPriority ?? false;

  @override
  Widget build(BuildContext context) {
    final tagOptions = _combinedTagOptions(ref);
    return _SheetScaffold(
      title: widget.existing == null ? '添加餐厅' : '编辑餐厅',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: '餐厅名称'),
              validator: _required,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _category,
              decoration: const InputDecoration(labelText: '分类'),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: '人均价格'),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _address,
              decoration: const InputDecoration(labelText: '地址/距离备注'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _latitude,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: '纬度'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: _longitude,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: '经度'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _imageUrl,
              decoration: const InputDecoration(labelText: '图片 URL（可选）'),
            ),
            const SizedBox(height: 12),
            _TagPicker(
              title: '标签',
              options: tagOptions,
              selected: _tags,
              onChanged: () => setState(() {}),
            ),
            _TagPicker(
              title: '支持方式',
              options: mealModes.where((e) => e != '都可以').toList(),
              selected: _modes,
              allowCustom: false,
              onChanged: () => setState(() {}),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('黑名单'),
              value: _isBlocked,
              onChanged: (value) => setState(() => _isBlocked = value),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('低优先级'),
              value: _isLowPriority,
              onChanged: (value) => setState(() => _isLowPriority = value),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.save_outlined),
              label: const Text('保存餐厅'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(catalogRepositoryProvider);
    final existing = widget.existing;
    if (existing == null) {
      await repo.addRestaurant(
        name: _name.text,
        category: _category.text,
        averagePrice: int.tryParse(_price.text),
        address: _address.text,
        latitude: double.tryParse(_latitude.text),
        longitude: double.tryParse(_longitude.text),
        tags: _tags.toList(),
        supportedModes: _modes.toList(),
        isBlocked: _isBlocked,
        isLowPriority: _isLowPriority,
        imageUrl: _imageUrl.text,
      );
    } else {
      await repo.updateRestaurant(
        id: existing.id,
        name: _name.text,
        category: _category.text,
        averagePrice: int.tryParse(_price.text),
        address: _address.text,
        latitude: double.tryParse(_latitude.text),
        longitude: double.tryParse(_longitude.text),
        tags: _tags.toList(),
        supportedModes: _modes.toList(),
        isBlocked: _isBlocked,
        isLowPriority: _isLowPriority,
        source: existing.source,
        sourcePoiId: existing.sourcePoiId,
        sourceUpdatedAt: existing.sourceUpdatedAt,
        externalRating: existing.externalRating,
        openingHoursJson: existing.openingHoursJson,
        phone: existing.phone,
        imageUrl: _imageUrl.text,
        rawJson: existing.rawJson,
        meituanShopId: existing.meituanShopId,
        meituanDeepLink: existing.meituanDeepLink,
        meituanWebUrl: existing.meituanWebUrl,
        meituanVerifiedAt: existing.meituanVerifiedAt,
        platformStatus: existing.platformStatus,
      );
    }
    if (mounted) Navigator.pop(context);
  }
}

class _FoodForm extends ConsumerStatefulWidget {
  const _FoodForm({this.existing});

  final FoodItemRow? existing;

  @override
  ConsumerState<_FoodForm> createState() => _FoodFormState();
}

class _FoodFormState extends ConsumerState<_FoodForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _price = TextEditingController(
    text: widget.existing?.price.toString() ?? '25',
  );
  late final _tags = decodeTags(widget.existing?.tagsJson ?? '[]').toSet();
  late final _restrictions = decodeTags(
    widget.existing?.restrictionTagsJson ?? '[]',
  ).toSet();
  late final _imageUrl = TextEditingController(
    text: widget.existing?.imageUrl ?? '',
  );
  late String? _restaurantId = widget.existing?.restaurantId;
  late bool _isBlocked = widget.existing?.isBlocked ?? false;
  late bool _isLowPriority = widget.existing?.isLowPriority ?? false;

  @override
  Widget build(BuildContext context) {
    final restaurants =
        ref.watch(restaurantsProvider).value ?? const <RestaurantRow>[];
    final tagOptions = _combinedTagOptions(ref);
    return _SheetScaffold(
      title: widget.existing == null ? '添加菜品' : '编辑菜品',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: '菜品名称'),
              validator: _required,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: '价格'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String?>(
              initialValue: _restaurantId,
              decoration: const InputDecoration(labelText: '所属餐厅（可选）'),
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('不绑定餐厅'),
                ),
                ...restaurants.map(
                  (item) => DropdownMenuItem<String?>(
                    value: item.id,
                    child: Text(item.name),
                  ),
                ),
              ],
              onChanged: (value) => setState(() => _restaurantId = value),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _imageUrl,
              decoration: const InputDecoration(labelText: '图片 URL（可选）'),
            ),
            const SizedBox(height: 12),
            _TagPicker(
              title: '标签',
              options: tagOptions,
              selected: _tags,
              onChanged: () => setState(() {}),
            ),
            _TagPicker(
              title: '忌口标签',
              options: commonRestrictions,
              selected: _restrictions,
              onChanged: () => setState(() {}),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('黑名单'),
              value: _isBlocked,
              onChanged: (value) => setState(() => _isBlocked = value),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('低优先级'),
              value: _isLowPriority,
              onChanged: (value) => setState(() => _isLowPriority = value),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.save_outlined),
              label: const Text('保存菜品'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(catalogRepositoryProvider);
    final existing = widget.existing;
    if (existing == null) {
      await repo.addFoodItem(
        restaurantId: _restaurantId,
        name: _name.text,
        price: int.tryParse(_price.text) ?? 0,
        tags: _tags.toList(),
        restrictionTags: _restrictions.toList(),
        isBlocked: _isBlocked,
        isLowPriority: _isLowPriority,
        imageUrl: _imageUrl.text,
      );
    } else {
      await repo.updateFoodItem(
        id: existing.id,
        restaurantId: _restaurantId,
        name: _name.text,
        price: int.tryParse(_price.text) ?? 0,
        tags: _tags.toList(),
        restrictionTags: _restrictions.toList(),
        isBlocked: _isBlocked,
        isLowPriority: _isLowPriority,
        imageUrl: _imageUrl.text,
      );
    }
    if (mounted) Navigator.pop(context);
  }
}

class _TagPicker extends StatelessWidget {
  const _TagPicker({
    required this.title,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.allowCustom = true,
  });

  final String title;
  final List<String> options;
  final Set<String> selected;
  final VoidCallback onChanged;
  final bool allowCustom;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: options.map((tag) {
              return FilterChip(
                label: Text(tag),
                selected: selected.contains(tag),
                onSelected: (value) {
                  value ? selected.add(tag) : selected.remove(tag);
                  onChanged();
                },
              );
            }).toList(),
          ),
          if (allowCustom) ...[
            const SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(labelText: '手输$title后按回车'),
              onSubmitted: (value) {
                final tag = value.trim();
                if (tag.isEmpty) return;
                selected.add(tag);
                onChanged();
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _CatalogAvatar extends StatelessWidget {
  const _CatalogAvatar({required this.icon, this.imageUrl});

  final IconData icon;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim();
    if (url != null && url.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          url,
          width: 44,
          height: 44,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _fallback(context),
        ),
      );
    }
    return _fallback(context);
  }

  Widget _fallback(BuildContext context) {
    final color = Theme.of(context).colorScheme.primaryContainer;
    final foreground = Theme.of(context).colorScheme.onPrimaryContainer;
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: foreground),
    );
  }
}

class _SheetScaffold extends StatelessWidget {
  const _SheetScaffold({required this.title, required this.child});

  final String title;
  final Widget child;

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _TagManagerSheet extends ConsumerStatefulWidget {
  const _TagManagerSheet();

  @override
  ConsumerState<_TagManagerSheet> createState() => _TagManagerSheetState();
}

class _TagManagerSheetState extends ConsumerState<_TagManagerSheet> {
  final _tag = TextEditingController();

  @override
  void dispose() {
    _tag.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tags = ref.watch(customTagsProvider).value ?? const <String>[];
    return _SheetScaffold(
      title: '标签管理',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _tag,
                  decoration: const InputDecoration(labelText: '新增自定义标签'),
                  onSubmitted: (_) => _add(),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(onPressed: _add, child: const Text('添加')),
            ],
          ),
          const SizedBox(height: 12),
          if (tags.isEmpty)
            const EmptyState(title: '暂无自定义标签', subtitle: '常用标签仍会保留。')
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags.map((tag) {
                return InputChip(
                  label: Text(tag),
                  onPressed: () => _rename(tag),
                  onDeleted: () => ref
                      .read(preferenceRepositoryProvider)
                      .deleteCustomTag(tag),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  Future<void> _add() async {
    await ref.read(preferenceRepositoryProvider).addCustomTag(_tag.text);
    _tag.clear();
  }

  Future<void> _rename(String tag) async {
    final controller = TextEditingController(text: tag);
    final next = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('重命名标签'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: '标签名称'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('保存'),
          ),
        ],
      ),
    );
    if (next == null) return;
    await ref.read(preferenceRepositoryProvider).renameCustomTag(tag, next);
  }
}

class _QuickAddSheet extends ConsumerStatefulWidget {
  const _QuickAddSheet({required this.target});

  final QuickAddTarget target;

  @override
  ConsumerState<_QuickAddSheet> createState() => _QuickAddSheetState();
}

class _QuickAddSheetState extends ConsumerState<_QuickAddSheet> {
  final _text = TextEditingController();
  QuickAddParseResult? _lastResult;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRestaurant = widget.target == QuickAddTarget.restaurant;
    return _SheetScaffold(
      title: isRestaurant ? '快速添加餐厅' : '快速添加菜品',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isRestaurant
                ? '每行：名称, 分类, 人均价格, 标签1 标签2'
                : '每行：名称, 餐厅名称, 价格, 标签1 标签2',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _text,
            minLines: 6,
            maxLines: 10,
            decoration: const InputDecoration(
              labelText: '批量文本',
              hintText: '青禾轻食, 轻食, 38, 清淡 减脂',
              alignLabelWithHint: true,
            ),
          ),
          if (_lastResult?.hasErrors == true) ...[
            const SizedBox(height: 10),
            ..._lastResult!.errors.map(
              (error) => Text(
                '第 ${error.lineNumber} 行：${error.message}',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ],
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _submit,
            icon: const Icon(Icons.playlist_add_check_outlined),
            label: const Text('解析并添加'),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    final result = const QuickAddParser().parse(_text.text);
    setState(() => _lastResult = result);
    if (result.drafts.isEmpty) return;
    final repo = ref.read(catalogRepositoryProvider);
    final restaurants =
        ref.read(restaurantsProvider).value ?? const <RestaurantRow>[];
    final restaurantByName = {for (final item in restaurants) item.name: item};
    for (final draft in result.drafts) {
      if (widget.target == QuickAddTarget.restaurant) {
        await repo.addRestaurant(
          name: draft.name,
          category: draft.secondField,
          averagePrice: draft.price,
          tags: draft.tags,
        );
      } else {
        await repo.addFoodItem(
          restaurantId: restaurantByName[draft.secondField]?.id,
          name: draft.name,
          price: draft.price,
          tags: draft.tags,
        );
      }
    }
    if (!mounted) return;
    final message = result.hasErrors
        ? '已添加 ${result.drafts.length} 条，${result.errors.length} 行未写入。'
        : '已添加 ${result.drafts.length} 条。';
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
    if (!result.hasErrors) Navigator.pop(context);
  }
}

Future<bool> _confirmDelete(BuildContext context, String title) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('确认删除？'),
      content: Text('删除「$title」后不可恢复。'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('删除'),
        ),
      ],
    ),
  );
  return result ?? false;
}

String? _required(String? value) =>
    value == null || value.trim().isEmpty ? '必填' : null;

List<String> _combinedTagOptions(WidgetRef ref) {
  final custom = ref.watch(customTagsProvider).value ?? const <String>[];
  return {...commonFoodTags, ...custom}.toList()..sort();
}

enum _PlaceSort { distance, rating, price }

class _PlaceImportSheet extends ConsumerStatefulWidget {
  const _PlaceImportSheet();

  @override
  ConsumerState<_PlaceImportSheet> createState() => _PlaceImportSheetState();
}

class _PlaceImportSheetState extends ConsumerState<_PlaceImportSheet> {
  final _query = TextEditingController(text: '餐厅');
  final _radius = TextEditingController(text: '3');
  final _batchTags = TextEditingController();
  List<NearbyRestaurant> _results = const [];
  final _selectedKeys = <String>{};
  bool _loading = false;
  bool _locating = false;
  double _radiusKm = 3;
  double? _latitude;
  double? _longitude;
  String _locationStatus = '正在定位当前位置...';
  _PlaceSort _sort = _PlaceSort.distance;
  String _category = '全部';
  bool _onlyWithPhone = false;
  bool _onlyWithOpening = false;
  DuplicateImportAction _duplicateAction = DuplicateImportAction.skip;
  String _emptyTitle = '暂无附近结果';
  String _emptySubtitle = '允许定位后会自动搜索，也可以调整关键词或半径。';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _locateAndSearch());
  }

  @override
  void dispose() {
    _query.dispose();
    _radius.dispose();
    _batchTags.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visibleResults = _filteredResults();
    final categories = [
      '全部',
      ..._results.map((item) => item.category ?? '高德候选').toSet(),
    ];
    final selectedCategory = categories.contains(_category) ? _category : '全部';
    return _SheetScaffold(
      title: '高德附近餐厅导入',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _query,
            decoration: InputDecoration(
              labelText: '搜索关键词',
              suffixIcon: IconButton(
                onPressed: _search,
                icon: const Icon(Icons.search),
              ),
            ),
            onSubmitted: (_) => _search(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _radius,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: '搜索半径（公里）'),
                  onChanged: (value) {
                    final parsed = double.tryParse(value);
                    if (parsed == null) return;
                    _setRadius(
                      parsed,
                      updateText:
                          parsed !=
                          ExternalMerchantLinkService.normalizeRadiusKm(parsed),
                    );
                  },
                  onSubmitted: (_) => _search(),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton.tonalIcon(
                onPressed: _loading || _locating ? null : _search,
                icon: const Icon(Icons.refresh_outlined),
                label: const Text('重新搜索'),
              ),
            ],
          ),
          Slider(
            value: _radiusKm,
            min: ExternalMerchantLinkService.minRadiusKm,
            max: ExternalMerchantLinkService.maxRadiusKm,
            divisions: 399,
            label: '${_radiusKm.toStringAsFixed(_radiusKm < 1 ? 1 : 0)}km',
            onChanged: (value) => _setRadius(value),
            onChangeEnd: (_) => _search(),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [0.5, 1.0, 3.0, 5.0, 10.0, 40.0].map((value) {
                return ChoiceChip(
                  label: Text(
                    value < 1 ? '500m' : '${value.toStringAsFixed(0)}km',
                  ),
                  selected: _radiusKm == value,
                  onSelected: (_) {
                    _setRadius(value);
                    _search();
                  },
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                _latitude == null
                    ? Icons.location_searching_outlined
                    : Icons.my_location_outlined,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _locationStatus,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              TextButton(
                onPressed: _locating ? null : _locateAndSearch,
                child: Text(_locating ? '定位中' : '重新定位'),
              ),
              TextButton(
                onPressed: _setManualLocation,
                child: const Text('手动位置'),
              ),
              TextButton(
                onPressed: _chooseRecentLocation,
                child: const Text('最近位置'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<_PlaceSort>(
                          initialValue: _sort,
                          decoration: const InputDecoration(labelText: '排序'),
                          items: const [
                            DropdownMenuItem(
                              value: _PlaceSort.distance,
                              child: Text('距离优先'),
                            ),
                            DropdownMenuItem(
                              value: _PlaceSort.rating,
                              child: Text('评分优先'),
                            ),
                            DropdownMenuItem(
                              value: _PlaceSort.price,
                              child: Text('价格优先'),
                            ),
                          ],
                          onChanged: (value) =>
                              setState(() => _sort = value ?? _sort),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedCategory,
                          decoration: const InputDecoration(labelText: '分类'),
                          items: categories
                              .map(
                                (item) => DropdownMenuItem(
                                  value: item,
                                  child: Text(
                                    item,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (value) =>
                              setState(() => _category = value ?? '全部'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Wrap(
                      spacing: 8,
                      children: [
                        FilterChip(
                          label: const Text('有电话'),
                          selected: _onlyWithPhone,
                          onSelected: (value) =>
                              setState(() => _onlyWithPhone = value),
                        ),
                        FilterChip(
                          label: const Text('有营业信息'),
                          selected: _onlyWithOpening,
                          onSelected: (value) =>
                              setState(() => _onlyWithOpening = value),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          if (_loading) const LinearProgressIndicator(),
          if (!_loading && visibleResults.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: EmptyState(title: _emptyTitle, subtitle: _emptySubtitle),
            ),
          if (!_loading && visibleResults.isNotEmpty) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    TextField(
                      controller: _batchTags,
                      decoration: const InputDecoration(
                        labelText: '批量标签',
                        hintText: '例如：午餐 快餐',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<DuplicateImportAction>(
                            initialValue: _duplicateAction,
                            decoration: const InputDecoration(labelText: '重复项'),
                            items: const [
                              DropdownMenuItem(
                                value: DuplicateImportAction.skip,
                                child: Text('跳过重复'),
                              ),
                              DropdownMenuItem(
                                value: DuplicateImportAction.updateExisting,
                                child: Text('更新现有'),
                              ),
                              DropdownMenuItem(
                                value: DuplicateImportAction.createAnyway,
                                child: Text('仍然导入'),
                              ),
                            ],
                            onChanged: (value) => setState(
                              () => _duplicateAction =
                                  value ?? DuplicateImportAction.skip,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.icon(
                          onPressed: _selectedKeys.isEmpty
                              ? null
                              : () => _importSelected(visibleResults),
                          icon: const Icon(Icons.download_done_outlined),
                          label: Text('导入 ${_selectedKeys.length} 个'),
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            final keys = visibleResults.map(_placeKey).toSet();
                            if (_selectedKeys.containsAll(keys)) {
                              _selectedKeys.removeAll(keys);
                            } else {
                              _selectedKeys.addAll(keys);
                            }
                          });
                        },
                        child: const Text('全选/取消'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          ...visibleResults.map(
            (place) => Card(
              child: Column(
                children: [
                  CheckboxListTile(
                    value: _selectedKeys.contains(_placeKey(place)),
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          _selectedKeys.add(_placeKey(place));
                        } else {
                          _selectedKeys.remove(_placeKey(place));
                        }
                      });
                    },
                    secondary: place.imageUrl == null
                        ? const Icon(Icons.storefront_outlined)
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              place.imageUrl!,
                              width: 46,
                              height: 46,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  const Icon(Icons.storefront_outlined),
                            ),
                          ),
                    title: Text(place.name),
                    subtitle: Text(
                      [
                        if (place.distanceMeters != null)
                          _formatDistance(place.distanceMeters!),
                        place.category ?? '高德候选',
                        place.source,
                        _platformLabel(place),
                        if (place.phone != null) place.phone!,
                        _openingLabel(place.openingHours),
                        if (place.meituanDeepLink != null ||
                            place.meituanWebUrl != null)
                          '有美团详情链接',
                        place.address,
                      ].join(' · '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    controlAffinity: ListTileControlAffinity.trailing,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => _import(place),
                      child: const Text('单独导入'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _setRadius(double value, {bool updateText = true}) {
    final next = ExternalMerchantLinkService.normalizeRadiusKm(value);
    if (!mounted) return;
    setState(() => _radiusKm = next);
    if (updateText) {
      _radius.text = next < 1
          ? next.toStringAsFixed(1)
          : next.toStringAsFixed(next.truncateToDouble() == next ? 0 : 1);
    }
  }

  Future<void> _locateAndSearch() async {
    final ok = await _showLocationExplanation();
    if (!ok) {
      await _search();
      return;
    }
    setState(() {
      _locating = true;
      _locationStatus = '正在定位当前位置...';
    });
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!mounted) return;
      if (!enabled) {
        setState(() {
          _locationStatus = '定位服务未开启，将使用关键词搜索。';
          _emptyTitle = '定位未开启';
          _emptySubtitle = '仍可输入关键词搜索，或使用手动位置继续附近导入。';
        });
        await _search();
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (!mounted) return;
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (!mounted) return;
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          _locationStatus = '未授权定位，将使用关键词搜索。';
          _emptyTitle = '未授权定位';
          _emptySubtitle = '可使用关键词搜索，或在本表单里填写手动位置。';
        });
        await _search();
        return;
      }
      final position = await Geolocator.getCurrentPosition();
      if (!mounted) return;
      await ref
          .read(preferenceRepositoryProvider)
          .save(
            lastLatitude: position.latitude,
            lastLongitude: position.longitude,
          );
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
        _locationStatus =
            '已定位：${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}';
      });
      await _search();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _locationStatus = '定位暂不可用，将使用关键词搜索。';
        _emptyTitle = '定位暂不可用';
        _emptySubtitle = '可以先手动添加餐厅，或填写经纬度后重新搜索。';
      });
      await _search();
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  Future<void> _search() async {
    setState(() => _loading = true);
    try {
      final results = await ref
          .read(placeSearchServiceProvider)
          .search(
            _query.text,
            latitude: _latitude,
            longitude: _longitude,
            radiusMeters: ExternalMerchantLinkService.radiusMetersFromKm(
              _radiusKm,
            ),
          );
      if (!mounted) return;
      setState(() {
        _results = results;
        _selectedKeys.clear();
        if (results.isEmpty) {
          _emptyTitle = '没有找到附近餐厅';
          _emptySubtitle = '试试放大半径、换关键词，或直接手动添加。';
        }
      });
    } on PlaceSearchConfigurationException catch (error) {
      if (!mounted) return;
      setState(() {
        _results = const [];
        _emptyTitle = '需要配置高德 Key';
        _emptySubtitle = '到设置页填写高德 Web服务 Key 后再搜索；手动添加不受影响。';
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.message)));
    } on PlaceSearchException catch (error) {
      if (!mounted) return;
      setState(() {
        _emptyTitle = '地点搜索失败';
        _emptySubtitle = '网络或高德接口暂不可用，仍可手动添加餐厅。';
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.message)));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _import(NearbyRestaurant place) async {
    final detailed = await ref
        .read(placeSearchServiceProvider)
        .fetchDetails(place)
        .catchError((_) => place);
    final result = await ref
        .read(catalogRepositoryProvider)
        .importNearbyRestaurant(detailed, duplicateAction: _duplicateAction);
    if (!mounted) return;
    final message = switch (result.status) {
      RestaurantImportStatus.created => '已导入「${detailed.name}」。',
      RestaurantImportStatus.updated => '已更新已导入的「${detailed.name}」。',
      RestaurantImportStatus.duplicate =>
        '疑似已存在：${result.duplicate?.name ?? detailed.name}，未重复导入。',
    };
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
    if (result.status != RestaurantImportStatus.duplicate) {
      Navigator.pop(context);
    }
  }

  Future<void> _importSelected(List<NearbyRestaurant> visibleResults) async {
    final selected = visibleResults
        .where((place) => _selectedKeys.contains(_placeKey(place)))
        .toList();
    if (selected.isEmpty) return;
    final detailed = <NearbyRestaurant>[];
    for (final place in selected) {
      final detail = await ref
          .read(placeSearchServiceProvider)
          .fetchDetails(place)
          .catchError((_) => place);
      detailed.add(detail);
    }
    final tags = _batchTags.text
        .split(RegExp(r'\s+'))
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
    final summary = await ref
        .read(catalogRepositoryProvider)
        .importNearbyRestaurants(
          detailed,
          tags: tags,
          duplicateAction: _duplicateAction,
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '批量导入完成：新增 ${summary.created}，更新 ${summary.updated}，跳过 ${summary.skipped}。',
        ),
      ),
    );
    Navigator.pop(context);
  }

  String _formatDistance(int meters) {
    if (meters < 1000) return '$meters 米';
    return '${(meters / 1000).toStringAsFixed(1)} 公里';
  }

  String _platformLabel(NearbyRestaurant place) {
    return switch (place.platformStatus) {
      MerchantPlatformStatus.meituanVerified => '美团已验证',
      MerchantPlatformStatus.meituanLinked => '已关联美团',
      MerchantPlatformStatus.unknown => '未验证平台',
    };
  }

  List<NearbyRestaurant> _filteredResults() {
    final availableCategories = _results
        .map((item) => item.category ?? '高德候选')
        .toSet();
    final category = availableCategories.contains(_category) ? _category : '全部';
    final items = _results.where((item) {
      final hitCategory =
          category == '全部' || (item.category ?? '高德候选') == category;
      final hitPhone = !_onlyWithPhone || item.phone != null;
      final hitOpening = !_onlyWithOpening || item.openingHours != null;
      return hitCategory && hitPhone && hitOpening;
    }).toList();
    if (_sort == _PlaceSort.distance) {
      items.sort(
        (a, b) => (a.distanceMeters ?? 1 << 30).compareTo(
          b.distanceMeters ?? 1 << 30,
        ),
      );
    } else if (_sort == _PlaceSort.rating) {
      items.sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));
    } else {
      items.sort(
        (a, b) =>
            (a.averagePrice ?? 1 << 30).compareTo(b.averagePrice ?? 1 << 30),
      );
    }
    return items;
  }

  String _openingLabel(String? openingHours) {
    if (openingHours == null) return OpeningStatus.unknown.label;
    final status = const OpeningHoursInterpreter().statusFor(
      openingHours,
      DateTime.now(),
    );
    return status.label;
  }

  Future<bool> _showLocationExplanation() async {
    if (_latitude != null && _longitude != null) return true;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('定位附近餐厅'),
        content: const Text(
          'EatWise 会使用当前位置向高德搜索附近餐厅。位置只用于本次搜索和上次位置记忆，不会上传用餐历史。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('先不用'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('允许定位'),
          ),
        ],
      ),
    );
    return accepted ?? false;
  }

  Future<void> _setManualLocation() async {
    final pref = await ref.read(preferenceRepositoryProvider).get();
    if (!mounted) return;
    final lat = TextEditingController(
      text: (_latitude ?? pref.lastLatitude)?.toString() ?? '',
    );
    final lng = TextEditingController(
      text: (_longitude ?? pref.lastLongitude)?.toString() ?? '',
    );
    final name = TextEditingController(text: '手动位置');
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('手动位置'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: lat,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: '纬度'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: lng,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: '经度'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: '位置名称'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('使用'),
          ),
        ],
      ),
    );
    if (saved != true) return;
    final nextLat = double.tryParse(lat.text.trim());
    final nextLng = double.tryParse(lng.text.trim());
    if (nextLat == null || nextLng == null) return;
    await ref
        .read(preferenceRepositoryProvider)
        .save(lastLatitude: nextLat, lastLongitude: nextLng);
    await ref
        .read(preferenceRepositoryProvider)
        .addRecentLocation(
          RecentLocation(
            id: 'manual-${DateTime.now().microsecondsSinceEpoch}',
            name: name.text.trim().isEmpty ? '手动位置' : name.text.trim(),
            latitude: nextLat,
            longitude: nextLng,
            source: 'manual',
            lastUsedAt: DateTime.now(),
          ),
        );
    if (!mounted) return;
    setState(() {
      _latitude = nextLat;
      _longitude = nextLng;
      _locationStatus =
          '手动位置：${nextLat.toStringAsFixed(4)}, ${nextLng.toStringAsFixed(4)}';
    });
    await _search();
  }

  Future<void> _chooseRecentLocation() async {
    final pref = await ref.read(preferenceRepositoryProvider).get();
    final locations = ref
        .read(preferenceRepositoryProvider)
        .decodeRecentLocations(pref);
    if (!mounted) return;
    if (locations.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('暂无最近位置。')));
      return;
    }
    final selected = await showDialog<RecentLocation>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('最近位置'),
        children: [
          for (final location in locations)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, location),
              child: Text(
                '${location.name} · ${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)}',
              ),
            ),
        ],
      ),
    );
    if (selected == null) return;
    await ref
        .read(preferenceRepositoryProvider)
        .save(
          lastLatitude: selected.latitude,
          lastLongitude: selected.longitude,
        );
    if (!mounted) return;
    setState(() {
      _latitude = selected.latitude;
      _longitude = selected.longitude;
      _locationStatus =
          '${selected.name}：${selected.latitude.toStringAsFixed(4)}, ${selected.longitude.toStringAsFixed(4)}';
    });
    await _search();
  }

  String _placeKey(NearbyRestaurant place) {
    return '${place.source}:${place.sourcePoiId ?? place.name}:${place.latitude}:${place.longitude}';
  }
}
