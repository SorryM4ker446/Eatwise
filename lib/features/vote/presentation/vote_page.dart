import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/cloud_sync_service.dart';
import '../../recommendation/application/recommendation_service.dart';
import '../../recommendation/domain/recommendation_models.dart';
import '../../shared/data/providers.dart';
import '../../shared/data/repositories.dart';
import '../application/vote_service.dart';
import '../application/vote_staging.dart';
import '../domain/vote_models.dart';

class VotePage extends ConsumerStatefulWidget {
  const VotePage({super.key, this.initialRoomCode});

  final String? initialRoomCode;

  @override
  ConsumerState<VotePage> createState() => _VotePageState();
}

class _VotePageState extends ConsumerState<VotePage> {
  final _voter = TextEditingController();
  final _roomCode = TextEditingController();
  final _roomTitle = TextEditingController(text: 'EatWise 饭局');
  final _budget = TextEditingController(text: '80');
  final _distance = TextEditingController(text: '3');
  final _candidateCount = TextEditingController(text: '8');
  final _expiresHours = TextEditingController(text: '6');
  List<RecommendationCandidate> _candidates = const [];
  final _votes = <LocalVote>[];
  final _remoteOptionIds = <String, String>{};
  String? _remoteRoomId;
  String? _candidateId;
  double _score = 4;
  bool _rejected = false;
  bool _allowNewCandidates = false;

  @override
  void initState() {
    super.initState();
    _roomCode.text = widget.initialRoomCode ?? '';
    Future.microtask(_loadCandidates);
    if (widget.initialRoomCode?.trim().isNotEmpty == true) {
      Future.microtask(_joinCloudRoom);
    }
  }

  @override
  void dispose() {
    _voter.dispose();
    _roomCode.dispose();
    _roomTitle.dispose();
    _budget.dispose();
    _distance.dispose();
    _candidateCount.dispose();
    _expiresHours.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final staged = ref.watch(stagedVoteCandidatesProvider);
    final allCandidates = {
      for (final item in [...staged, ..._candidates]) item.id: item,
    }.values.toList();
    final results = const VoteService().calculate(allCandidates, _votes);
    final winner = results.isEmpty ? null : results.first;
    return Scaffold(
      appBar: AppBar(title: const Text('本机饭搭子投票')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('云端房间', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _roomCode,
                          decoration: const InputDecoration(labelText: '房间码'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonalIcon(
                        onPressed: _joinCloudRoom,
                        icon: const Icon(Icons.login_outlined),
                        label: const Text('加入'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _roomTitle,
                    decoration: const InputDecoration(labelText: '饭局标题'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _budget,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: '预算'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _distance,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: '距离 km'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _candidateCount,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: '候选数'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _expiresHours,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: '有效小时'),
                        ),
                      ),
                    ],
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('允许成员新增候选'),
                    value: _allowNewCandidates,
                    onChanged: (value) =>
                        setState(() => _allowNewCandidates = value),
                  ),
                  if (_remoteRoomId != null) ...[
                    const SizedBox(height: 8),
                    Text('已加入云端房间，提交投票会同步到 Supabase。'),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: _endCloudRoom,
                      icon: const Icon(Icons.event_busy_outlined),
                      label: const Text('结束云端饭局'),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('快速投票', style: Theme.of(context).textTheme.titleLarge),
                  if (staged.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text('已从推荐页加入 ${staged.length} 个候选。'),
                  ],
                  const SizedBox(height: 12),
                  TextField(
                    controller: _voter,
                    decoration: const InputDecoration(labelText: '参与者昵称'),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: _candidateId,
                    decoration: const InputDecoration(labelText: '候选项'),
                    items: allCandidates.map((candidate) {
                      return DropdownMenuItem(
                        value: candidate.id,
                        child: Text(candidate.title),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() => _candidateId = value),
                  ),
                  const SizedBox(height: 10),
                  Text('打分：${_score.toStringAsFixed(0)}'),
                  Slider(
                    value: _score,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    label: _score.toStringAsFixed(0),
                    onChanged: (value) => setState(() => _score = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('排雷这个选项'),
                    value: _rejected,
                    onChanged: (value) => setState(() => _rejected = value),
                  ),
                  FilledButton.icon(
                    onPressed: _addVote,
                    icon: const Icon(Icons.how_to_vote_outlined),
                    label: const Text('提交这一票'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: allCandidates.isEmpty
                        ? null
                        : () => _createCloudRoom(allCandidates),
                    icon: const Icon(Icons.cloud_upload_outlined),
                    label: const Text('创建云端房间'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (winner != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '当前最优：${winner.candidate.title}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '综合分 ${winner.finalScore.toStringAsFixed(2)} · 平均票 ${winner.averageScore.toStringAsFixed(1)} · 排雷 ${winner.rejectCount}',
                    ),
                    const SizedBox(height: 10),
                    FilledButton.tonalIcon(
                      onPressed: () => _createMeal(winner.candidate),
                      icon: const Icon(Icons.restaurant_outlined),
                      label: const Text('生成共同用餐记录'),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          if (_remoteRoomId != null) ...[
            Text('云端实时结果', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            StreamBuilder<List<RemoteVoteResult>>(
              stream: ref
                  .read(cloudSyncServiceProvider)
                  .watchRemoteVoteResults(_remoteRoomId!),
              builder: (context, snapshot) {
                final remoteResults =
                    snapshot.data ?? const <RemoteVoteResult>[];
                if (snapshot.hasError) {
                  return Card(
                    child: ListTile(
                      title: const Text('实时结果加载失败'),
                      subtitle: Text('${snapshot.error}'),
                    ),
                  );
                }
                if (remoteResults.isEmpty) {
                  return const Card(
                    child: ListTile(
                      title: Text('等待云端投票'),
                      subtitle: Text('有人提交投票后会自动刷新。'),
                    ),
                  );
                }
                return Column(
                  children: remoteResults.map((result) {
                    return Card(
                      child: ListTile(
                        title: Text(result.title),
                        subtitle: Text(
                          '综合 ${result.finalScore.toStringAsFixed(2)} · 平均 ${result.averageScore.toStringAsFixed(1)} · 排雷 ${result.rejectCount} · ${result.voteCount} 票',
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 12),
          ],
          Text('投票结果', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ...results.map((result) {
            return Card(
              child: ListTile(
                title: Text(result.candidate.title),
                subtitle: Text(
                  '综合 ${result.finalScore.toStringAsFixed(2)} · 平均 ${result.averageScore.toStringAsFixed(1)} · 排雷 ${result.rejectCount}',
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Future<void> _loadCandidates() async {
    final service = ref.read(recommendationServiceProvider);
    final loaded = await service.loadCandidates(
      RecommendationInput(maxBudget: 80, mealMode: '都可以'),
    );
    final available = loaded.where((item) => !item.isBlocked).take(8).toList();
    if (!mounted) return;
    setState(() {
      _candidates = available;
      _candidateId = available.isEmpty ? null : available.first.id;
    });
  }

  void _addVote() {
    final voterName = _voter.text.trim();
    final staged = ref.read(stagedVoteCandidatesProvider);
    final candidate = [
      ...staged,
      ..._candidates,
    ].where((item) => item.id == _candidateId).firstOrNull;
    if (voterName.isEmpty || candidate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请填写昵称并选择候选项。')));
      return;
    }
    final submittedScore = _score;
    final submittedRejected = _rejected;
    setState(() {
      _votes.add(
        LocalVote(
          voterName: voterName,
          candidate: candidate,
          score: submittedScore,
          isRejected: submittedRejected,
        ),
      );
      _rejected = false;
      _score = 4;
    });
    final remoteRoomId = _remoteRoomId;
    final remoteOptionId = _remoteOptionIds[candidate.id];
    if (remoteRoomId != null && remoteOptionId != null) {
      ref
          .read(cloudSyncServiceProvider)
          .submitRemoteVote(
            remoteRoomId: remoteRoomId,
            remoteOptionId: remoteOptionId,
            voterName: voterName,
            score: submittedScore,
            isRejected: submittedRejected,
          );
    }
  }

  Future<void> _createMeal(RecommendationCandidate candidate) async {
    await ref
        .read(voteRepositoryProvider)
        .saveLocalRoom(
          title: '本机饭局',
          options: _candidates
              .map(
                (item) => VoteOptionDraft(
                  targetType: item.targetType,
                  targetId: item.id,
                  title: item.title,
                  price: item.price,
                  distanceKm: item.distanceKm,
                ),
              )
              .toList(),
          votes: _votes
              .map(
                (vote) => VoteDraft(
                  optionTargetId: vote.candidate.id,
                  voterName: vote.voterName,
                  score: vote.score,
                  isRejected: vote.isRejected,
                ),
              )
              .toList(),
        );
    await ref
        .read(mealRecordRepositoryProvider)
        .createManual(
          title: candidate.title,
          actualCost: candidate.price,
          note: '本机投票结果',
        );
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('已生成共同用餐记录。')));
    }
  }

  Future<void> _createCloudRoom(
    List<RecommendationCandidate> candidates,
  ) async {
    final options = candidates
        .map(
          (item) => VoteOptionDraft(
            targetType: item.targetType,
            targetId: item.id,
            title: item.title,
            price: item.price,
            distanceKm: item.distanceKm,
          ),
        )
        .toList();
    final settings = _voteRoomSettings(options.length);
    final remote = await ref
        .read(cloudSyncServiceProvider)
        .createRemoteVoteRoom(
          title: settings.title,
          options: options,
          settings: settings,
        );
    if (!mounted) return;
    if (remote == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请先在设置里配置并启用 Supabase。')));
      return;
    }
    await ref
        .read(voteRepositoryProvider)
        .saveLocalRoom(
          title: settings.title,
          options: options,
          votes: _votes
              .map(
                (vote) => VoteDraft(
                  optionTargetId: vote.candidate.id,
                  voterName: vote.voterName,
                  score: vote.score,
                  isRejected: vote.isRejected,
                ),
              )
              .toList(),
          roomCode: remote.roomCode,
          shareLink: remote.shareLink,
          isSynced: true,
          remoteId: remote.remoteId,
          budget: settings.budget,
          maxDistanceKm: settings.maxDistanceKm,
          candidateCount: settings.candidateCount,
          allowNewCandidates: settings.allowNewCandidates,
          expiresAt: settings.expiresAt(DateTime.now()),
          isCreator: true,
        );
    if (!mounted) return;
    setState(() {
      _remoteRoomId = remote.remoteId;
      _remoteOptionIds
        ..clear()
        ..addAll(remote.optionIdsByTargetId);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('云端房间已创建：${remote.roomCode}')));
  }

  VoteRoomSettings _voteRoomSettings(int fallbackCandidateCount) {
    final hours = int.tryParse(_expiresHours.text.trim()) ?? 6;
    final title = _roomTitle.text.trim().isEmpty
        ? 'EatWise 饭局'
        : _roomTitle.text.trim();
    return VoteRoomSettings(
      title: title,
      budget: int.tryParse(_budget.text.trim()),
      maxDistanceKm: double.tryParse(_distance.text.trim()),
      candidateCount:
          int.tryParse(_candidateCount.text.trim()) ?? fallbackCandidateCount,
      expiresIn: Duration(hours: hours.clamp(1, 168)),
      allowNewCandidates: _allowNewCandidates,
    );
  }

  Future<void> _endCloudRoom() async {
    final remoteRoomId = _remoteRoomId;
    if (remoteRoomId == null) return;
    await ref.read(cloudSyncServiceProvider).endRemoteVoteRoom(remoteRoomId);
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('云端饭局已结束。')));
  }

  Future<void> _joinCloudRoom() async {
    final snapshot = await ref
        .read(cloudSyncServiceProvider)
        .joinRemoteVoteRoom(_roomCode.text);
    if (!mounted) return;
    if (snapshot == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('没有找到房间，或 Supabase 尚未配置。')));
      return;
    }
    setState(() {
      _remoteRoomId = snapshot.remoteId;
      _remoteOptionIds
        ..clear()
        ..addEntries(
          snapshot.options.map(
            (item) => MapEntry(item.candidate.id, item.remoteOptionId),
          ),
        );
      _candidates = snapshot.options.map((item) => item.candidate).toList();
      _candidateId = _candidates.isEmpty ? null : _candidates.first.id;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('已加入：${snapshot.title}')));
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
