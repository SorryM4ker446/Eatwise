import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show Value;

import '../../../core/services/cloud_sync_service.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../catalog/presentation/catalog_page.dart';
import '../../shared/data/app_database.dart';
import '../../shared/data/data_management_service.dart';
import '../../shared/data/providers.dart';

final preferencesProvider = StreamProvider<UserPreferenceRow>((ref) {
  return ref.watch(preferenceRepositoryProvider).watch();
});

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(preferencesProvider);
    final restaurants =
        ref.watch(restaurantsProvider).value ?? const <RestaurantRow>[];
    final foods = ref.watch(foodItemsProvider).value ?? const <FoodItemRow>[];
    final blockedRestaurants = restaurants
        .where((item) => item.isBlocked)
        .toList();
    final blockedFoods = foods.where((item) => item.isBlocked).toList();
    final lowRestaurants = restaurants
        .where((item) => item.isLowPriority)
        .toList();
    final lowFoods = foods.where((item) => item.isLowPriority).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('设置与隐私')),
      body: AsyncValueView(
        value: preferences,
        data: (pref) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('AI 推荐理由'),
                      subtitle: const Text('后续接入大模型，默认关闭。'),
                      value: pref.aiEnabled,
                      onChanged: (value) => ref
                          .read(preferenceRepositoryProvider)
                          .save(aiEnabled: value),
                    ),
                    SwitchListTile(
                      title: const Text('云同步与实时协作'),
                      subtitle: Text(
                        pref.supabaseUrl?.isNotEmpty == true
                            ? 'Supabase 已配置，默认本地优先。'
                            : '填写 Supabase URL/key 后可同步。',
                      ),
                      value: pref.cloudSyncEnabled,
                      onChanged: (value) => ref
                          .read(preferenceRepositoryProvider)
                          .save(cloudSyncEnabled: value),
                    ),
                    ListTile(
                      leading: const Icon(Icons.cloud_outlined),
                      title: const Text('Supabase 配置'),
                      subtitle: Text(
                        pref.supabaseUrl?.isNotEmpty == true
                            ? pref.supabaseUrl!
                            : '未配置',
                      ),
                      onTap: () => _editSupabase(context, ref, pref),
                    ),
                    ListTile(
                      leading: const Icon(Icons.alternate_email_outlined),
                      title: const Text('邮箱身份绑定'),
                      subtitle: Text(
                        pref.authEmail?.isNotEmpty == true
                            ? pref.authEmail!
                            : '可发送邮箱验证码；不登录仍可本地使用。',
                      ),
                      onTap: () => _requestEmailOtp(context, ref, pref),
                    ),
                    ListTile(
                      leading: const Icon(Icons.verified_user_outlined),
                      title: Text(
                        '云状态：${_cloudStateLabel(pref.cloudConnectionState)}',
                      ),
                      subtitle: Text(_cloudSubtitle(pref)),
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: () => _restoreSession(context, ref),
                          icon: const Icon(Icons.restart_alt_outlined),
                          label: const Text('恢复会话'),
                        ),
                        TextButton.icon(
                          onPressed: () => _signOut(context, ref),
                          icon: const Icon(Icons.logout_outlined),
                          label: const Text('退出云身份'),
                        ),
                      ],
                    ),
                    ListTile(
                      leading: const Icon(Icons.receipt_long_outlined),
                      title: const Text('同步日志与冲突处理'),
                      subtitle: const Text('查看失败重试、冲突项和最近同步记录。'),
                      onTap: () => _showSyncCenter(context, ref),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.map_outlined),
                      title: const Text('高德地图配置'),
                      subtitle: Text(
                        pref.amapWebServiceKey?.isNotEmpty == true
                            ? 'Web服务 Key 已配置'
                            : '用于附近餐厅搜索，未配置时不请求高德接口。',
                      ),
                      onTap: () => _editAmap(context, ref, pref),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: DropdownButtonFormField<String>(
                        initialValue: pref.mapSource,
                        decoration: const InputDecoration(labelText: '地图源'),
                        items: const [
                          DropdownMenuItem(value: 'amap', child: Text('高德地图')),
                          DropdownMenuItem(
                            value: 'openstreetmap',
                            child: Text('OpenStreetMap 兜底'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            ref
                                .read(preferenceRepositoryProvider)
                                .save(mapSource: value);
                          }
                        },
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.savings_outlined),
                      title: const Text('本月餐饮预算'),
                      subtitle: Text(
                        pref.monthlyBudget == null
                            ? '未设置，统计页不会触发预算提醒。'
                            : '${pref.monthlyBudget} 元 / 月',
                      ),
                      onTap: () => _editMonthlyBudget(context, ref, pref),
                    ),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: DropdownButtonFormField<SyncScope>(
                        initialValue: SyncScope.fromName(pref.syncScope),
                        decoration: const InputDecoration(labelText: '同步范围'),
                        items: const [
                          DropdownMenuItem(
                            value: SyncScope.all,
                            child: Text('全部数据'),
                          ),
                          DropdownMenuItem(
                            value: SyncScope.catalog,
                            child: Text('只同步餐厅/菜品'),
                          ),
                          DropdownMenuItem(
                            value: SyncScope.history,
                            child: Text('只同步历史记录'),
                          ),
                          DropdownMenuItem(
                            value: SyncScope.voteOnly,
                            child: Text('只使用云端投票'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            ref
                                .read(preferenceRepositoryProvider)
                                .save(syncScope: value.name);
                          }
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: DropdownButtonFormField<SyncConflictStrategy>(
                        initialValue: SyncConflictStrategy.fromName(
                          pref.syncConflictStrategy,
                        ),
                        decoration: const InputDecoration(labelText: '冲突处理'),
                        items: const [
                          DropdownMenuItem(
                            value: SyncConflictStrategy.updatedAtWins,
                            child: Text('按更新时间合并'),
                          ),
                          DropdownMenuItem(
                            value: SyncConflictStrategy.localWins,
                            child: Text('本地优先'),
                          ),
                          DropdownMenuItem(
                            value: SyncConflictStrategy.remoteWins,
                            child: Text('云端优先'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            ref
                                .read(preferenceRepositoryProvider)
                                .save(syncConflictStrategy: value.name);
                          }
                        },
                      ),
                    ),
                    ListTile(
                      leading: const Icon(Icons.sync_outlined),
                      title: const Text('立即同步'),
                      subtitle: const Text('同步餐厅、菜品和用餐记录到 Supabase。'),
                      onTap: () => _syncNow(context, ref, pref),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text('黑名单', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (blockedRestaurants.isEmpty && blockedFoods.isEmpty)
                const Card(
                  child: ListTile(
                    title: Text('暂无黑名单'),
                    leading: Icon(Icons.check_circle_outline),
                  ),
                ),
              ...blockedRestaurants.map(
                (item) => Card(
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: const Text('餐厅'),
                    leading: const Icon(Icons.storefront_outlined),
                    trailing: TextButton(
                      onPressed: () => ref
                          .read(catalogRepositoryProvider)
                          .updateRestaurantBlocked(item.id, false),
                      child: const Text('恢复'),
                    ),
                  ),
                ),
              ),
              ...blockedFoods.map(
                (item) => Card(
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: const Text('菜品'),
                    leading: const Icon(Icons.ramen_dining_outlined),
                    trailing: TextButton(
                      onPressed: () => ref
                          .read(catalogRepositoryProvider)
                          .updateFoodBlocked(item.id, false),
                      child: const Text('恢复'),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text('低优先级', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (lowRestaurants.isEmpty && lowFoods.isEmpty)
                const Card(
                  child: ListTile(
                    title: Text('暂无低优先级项目'),
                    leading: Icon(Icons.trending_up_outlined),
                  ),
                ),
              ...lowRestaurants.map(
                (item) => Card(
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: const Text('餐厅'),
                    leading: const Icon(Icons.storefront_outlined),
                    trailing: TextButton(
                      onPressed: () => ref
                          .read(catalogRepositoryProvider)
                          .updateRestaurantLowPriority(item.id, false),
                      child: const Text('恢复'),
                    ),
                  ),
                ),
              ),
              ...lowFoods.map(
                (item) => Card(
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: const Text('菜品'),
                    leading: const Icon(Icons.ramen_dining_outlined),
                    trailing: TextButton(
                      onPressed: () => ref
                          .read(catalogRepositoryProvider)
                          .updateFoodLowPriority(item.id, false),
                      child: const Text('恢复'),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text('备份与数据管理', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.ios_share_outlined),
                      title: const Text('导出 JSON 备份'),
                      subtitle: const Text('可选择餐厅菜品、历史、偏好或投票范围。'),
                      onTap: () => _exportJson(context, ref),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.table_chart_outlined),
                      title: const Text('导出 CSV'),
                      subtitle: const Text('按单一数据集复制 CSV 到剪贴板。'),
                      onTap: () => _exportCsv(context, ref),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.restore_page_outlined),
                      title: const Text('从剪贴板导入 JSON'),
                      subtitle: const Text('按更新时间合并备份数据，失败不会改变现有数据。'),
                      onTap: () => _import(context, ref),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.folder_open_outlined),
                      title: const Text('从文件路径导入 JSON'),
                      subtitle: const Text('输入本机可访问的 JSON 文件路径进行恢复。'),
                      onTap: () => _importFromFile(context, ref),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.cleaning_services_outlined),
                      title: const Text('选择性清理'),
                      subtitle: const Text('清理历史、偏好、投票或优先级标记。'),
                      onTap: () => _clearScoped(context, ref),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.delete_outline),
                      title: const Text('全部重置为示例数据'),
                      subtitle: const Text('会删除本地记录、候选和投票房间。'),
                      onTap: () => _clear(context, ref),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _exportJson(BuildContext context, WidgetRef ref) async {
    final scopes = await _selectExportScopes(context);
    if (scopes == null) return;
    final preview = await ref
        .read(dataExportServiceProvider)
        .previewJsonBackup(scopes);
    if (!context.mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('导出预览'),
        content: Text('将导出：${preview.summary}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('导出'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    final json = await ref
        .read(dataExportServiceProvider)
        .exportJsonBackup(scopes);
    await Clipboard.setData(ClipboardData(text: json));
    if (!context.mounted) return;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('已复制 JSON 备份'),
        content: SingleChildScrollView(child: Text(json, maxLines: 18)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }

  Future<void> _exportCsv(BuildContext context, WidgetRef ref) async {
    final target = await showDialog<CsvExportTarget>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('选择 CSV 数据集'),
        children: [
          for (final item in CsvExportTarget.values)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, item),
              child: Text(item.label),
            ),
        ],
      ),
    );
    if (target == null) return;
    final csv = await ref.read(dataExportServiceProvider).exportCsv(target);
    await Clipboard.setData(ClipboardData(text: csv));
    if (!context.mounted) return;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('已复制 ${target.label} CSV'),
        content: SingleChildScrollView(
          child: Text(csv.isEmpty ? '暂无可导出的数据。' : csv, maxLines: 18),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('剪贴板里没有 JSON 数据。')));
      return;
    }
    try {
      final result = await ref.read(appDatabaseProvider).importJsonBackup(text);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('已导入/合并 ${result.importedRows} 行数据。')),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('导入失败：$error')));
    }
  }

  Future<void> _importFromFile(BuildContext context, WidgetRef ref) async {
    final path = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('从文件路径导入 JSON'),
        content: TextField(
          controller: path,
          decoration: const InputDecoration(labelText: 'JSON 文件路径'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('导入'),
          ),
        ],
      ),
    );
    if (saved != true) return;
    try {
      final text = await File(path.text.trim()).readAsString();
      final result = await ref.read(appDatabaseProvider).importJsonBackup(text);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('已从文件导入/合并 ${result.importedRows} 行数据。')),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('文件导入失败：$error')));
    }
  }

  Future<void> _clear(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认清空？'),
        content: const Text('本地数据会被清空，然后重新写入示例候选。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('清空'),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    await ref.read(appDatabaseProvider).clearUserData();
  }

  Future<void> _clearScoped(BuildContext context, WidgetRef ref) async {
    final scope = await showDialog<ClearDataScope>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('选择要清理的数据'),
        children: [
          for (final item in ClearDataScope.values)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, item),
              child: Text(item.label),
            ),
        ],
      ),
    );
    if (scope == null) return;
    if (!context.mounted) return;
    final preview = await ref
        .read(dataMaintenanceServiceProvider)
        .preview(scope);
    if (!context.mounted) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('清理${scope.label}？'),
        content: Text('${preview.summary}\n\n此操作只影响本地数据。建议先导出备份。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('清理'),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    await ref.read(dataMaintenanceServiceProvider).clear(scope);
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('已清理${scope.label}。')));
  }

  Future<Set<DataExportScope>?> _selectExportScopes(
    BuildContext context,
  ) async {
    var selected = <DataExportScope>{DataExportScope.all};
    return showDialog<Set<DataExportScope>>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: const Text('导出范围'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final scope in DataExportScope.values)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(scope.label),
                    value: selected.contains(scope),
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          if (scope == DataExportScope.all) {
                            selected = {DataExportScope.all};
                          } else {
                            selected.remove(DataExportScope.all);
                            selected.add(scope);
                          }
                        } else {
                          selected.remove(scope);
                        }
                      });
                    },
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('取消'),
              ),
              FilledButton(
                onPressed: selected.isEmpty
                    ? null
                    : () => Navigator.pop(context, selected),
                child: const Text('导出'),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _editSupabase(
    BuildContext context,
    WidgetRef ref,
    UserPreferenceRow pref,
  ) async {
    final url = TextEditingController(text: pref.supabaseUrl ?? '');
    final key = TextEditingController(text: pref.supabaseAnonKey ?? '');
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supabase 配置'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: url,
              decoration: const InputDecoration(labelText: 'Project URL'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: key,
              decoration: const InputDecoration(labelText: 'anon key'),
              obscureText: true,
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
            child: const Text('保存'),
          ),
        ],
      ),
    );
    if (saved != true) return;
    await ref
        .read(preferenceRepositoryProvider)
        .save(
          supabaseUrl: url.text.trim(),
          supabaseAnonKey: key.text.trim(),
          cloudSyncEnabled: true,
        );
  }

  Future<void> _requestEmailOtp(
    BuildContext context,
    WidgetRef ref,
    UserPreferenceRow pref,
  ) async {
    final email = TextEditingController(text: pref.authEmail ?? '');
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('邮箱身份绑定'),
        content: TextField(
          controller: email,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(labelText: '邮箱'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('发送验证码'),
          ),
        ],
      ),
    );
    if (saved != true) return;
    try {
      await ref.read(cloudSyncServiceProvider).requestEmailOtp(email.text);
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('已发送邮箱验证码。')));
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('发送失败：$error')));
    }
  }

  Future<void> _restoreSession(BuildContext context, WidgetRef ref) async {
    final status = await ref.read(cloudSyncServiceProvider).restoreSession();
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(status.message)));
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    await ref.read(cloudSyncServiceProvider).signOut();
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('已退出云端身份，本地数据保留。')));
  }

  Future<void> _showSyncCenter(BuildContext context, WidgetRef ref) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Consumer(
        builder: (context, ref, _) {
          return Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              MediaQuery.viewInsetsOf(context).bottom + 16,
            ),
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.72,
              child: ListView(
                children: [
                  Text(
                    '同步日志与冲突处理',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.tonalIcon(
                    onPressed: () async {
                      final status = await ref
                          .read(cloudSyncServiceProvider)
                          .retryFailed();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(status.message)));
                    },
                    icon: const Icon(Icons.replay_outlined),
                    label: const Text('重试失败同步'),
                  ),
                  const SizedBox(height: 12),
                  Text('待处理冲突', style: Theme.of(context).textTheme.titleMedium),
                  StreamBuilder<List<CloudConflictRow>>(
                    stream: ref
                        .read(cloudConflictRepositoryProvider)
                        .watchOpen(),
                    builder: (context, snapshot) {
                      final conflicts = snapshot.data ?? const [];
                      if (conflicts.isEmpty) {
                        return const Card(
                          child: ListTile(
                            leading: Icon(Icons.check_circle_outline),
                            title: Text('暂无冲突'),
                          ),
                        );
                      }
                      return Column(
                        children: conflicts.map((conflict) {
                          return Card(
                            child: ListTile(
                              title: Text(
                                '${conflict.objectType} · ${conflict.objectId}',
                              ),
                              subtitle: Text(
                                '检测时间 ${conflict.detectedAt}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: Wrap(
                                spacing: 4,
                                children: [
                                  TextButton(
                                    onPressed: () => ref
                                        .read(cloudSyncServiceProvider)
                                        .resolveConflict(conflict.id, 'local'),
                                    child: const Text('本地'),
                                  ),
                                  TextButton(
                                    onPressed: () => ref
                                        .read(cloudSyncServiceProvider)
                                        .resolveConflict(conflict.id, 'remote'),
                                    child: const Text('云端'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Text('最近日志', style: Theme.of(context).textTheme.titleMedium),
                  StreamBuilder<List<CloudSyncLogRow>>(
                    stream: ref
                        .read(cloudSyncLogRepositoryProvider)
                        .watchRecent(),
                    builder: (context, snapshot) {
                      final logs = snapshot.data ?? const [];
                      if (logs.isEmpty) {
                        return const Card(
                          child: ListTile(title: Text('暂无同步日志')),
                        );
                      }
                      return Column(
                        children: logs.map((log) {
                          return Card(
                            child: ListTile(
                              leading: Icon(
                                log.status == 'success'
                                    ? Icons.check_circle_outline
                                    : log.status == 'failed'
                                    ? Icons.error_outline
                                    : Icons.sync_outlined,
                              ),
                              title: Text('${log.operation} · ${log.status}'),
                              subtitle: Text(
                                '${log.message} · 重试 ${log.retryCount} 次',
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _editAmap(
    BuildContext context,
    WidgetRef ref,
    UserPreferenceRow pref,
  ) async {
    final key = TextEditingController(text: pref.amapWebServiceKey ?? '');
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('高德地图配置'),
        content: TextField(
          controller: key,
          decoration: const InputDecoration(labelText: 'Web服务 Key'),
          obscureText: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('保存'),
          ),
        ],
      ),
    );
    if (saved != true) return;
    await ref
        .read(preferenceRepositoryProvider)
        .save(amapWebServiceKey: key.text.trim());
  }

  Future<void> _editMonthlyBudget(
    BuildContext context,
    WidgetRef ref,
    UserPreferenceRow pref,
  ) async {
    final budget = TextEditingController(
      text: pref.monthlyBudget?.toString() ?? '',
    );
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('本月餐饮预算'),
        content: TextField(
          controller: budget,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: '预算金额（元）'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('保存'),
          ),
        ],
      ),
    );
    if (saved != true) return;
    final value = int.tryParse(budget.text.trim());
    if (value == null || value <= 0) {
      await (_clearMonthlyBudget(ref));
      return;
    }
    await ref.read(preferenceRepositoryProvider).save(monthlyBudget: value);
  }

  Future<void> _clearMonthlyBudget(WidgetRef ref) {
    final db = ref.read(appDatabaseProvider);
    return (db.update(
      db.userPreferences,
    )..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId))).write(
      UserPreferencesCompanion(
        monthlyBudget: const Value(null),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> _syncNow(
    BuildContext context,
    WidgetRef ref,
    UserPreferenceRow pref,
  ) async {
    final status = await ref
        .read(cloudSyncServiceProvider)
        .syncNow(
          scope: SyncScope.fromName(pref.syncScope),
          conflictStrategy: SyncConflictStrategy.fromName(
            pref.syncConflictStrategy,
          ),
        );
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(status.message)));
  }

  String _cloudStateLabel(String state) {
    return switch (CloudConnectionState.fromName(state)) {
      CloudConnectionState.notConfigured => '未配置',
      CloudConnectionState.signedOut => '未登录',
      CloudConnectionState.connected => '已连接',
      CloudConnectionState.syncing => '同步中',
      CloudConnectionState.failed => '失败',
    };
  }

  String _cloudSubtitle(UserPreferenceRow pref) {
    final identity = AuthIdentityKind.fromName(pref.authIdentityKind);
    final label = switch (identity) {
      AuthIdentityKind.local => '本地身份',
      AuthIdentityKind.anonymous => '匿名云身份',
      AuthIdentityKind.email => '邮箱身份',
    };
    final user = pref.cloudUserId == null
        ? '$label 未创建'
        : '$label ${pref.cloudUserId}';
    final synced = pref.lastSyncedAt == null
        ? '尚未同步'
        : '上次同步 ${pref.lastSyncedAt}';
    final error = pref.lastSyncError == null ? '' : ' · ${pref.lastSyncError}';
    return '$user · $synced$error';
  }
}
