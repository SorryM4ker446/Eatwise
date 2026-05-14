import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/catalog/presentation/catalog_page.dart';
import '../features/meal_record/presentation/feedback_page.dart';
import '../features/meal_record/presentation/history_page.dart';
import '../features/recommendation/presentation/home_page.dart';
import '../features/recommendation/presentation/recommendation_result_page.dart';
import '../features/settings/presentation/settings_page.dart';
import '../features/statistics/presentation/statistics_page.dart';
import '../features/vote/presentation/vote_page.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const MainShell()),
    GoRoute(
      path: '/recommendation-result',
      builder: (context, state) => RecommendationResultPage(
        payload: state.extra is RecommendationResultPayload
            ? state.extra! as RecommendationResultPayload
            : null,
      ),
    ),
    GoRoute(
      path: '/feedback/:id',
      builder: (context, state) =>
          FeedbackPage(recordId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/vote/:code',
      builder: (context, state) =>
          VotePage(initialRoomCode: state.pathParameters['code']),
    ),
  ],
);

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final _pages = const [
    HomePage(),
    CatalogPage(),
    HistoryPage(),
    StatisticsPage(),
    VotePage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu),
            label: '推荐',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: '管理',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: '历史',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: '统计',
          ),
          NavigationDestination(
            icon: Icon(Icons.how_to_vote_outlined),
            selectedIcon: Icon(Icons.how_to_vote),
            label: '投票',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: '设置',
          ),
        ],
      ),
    );
  }
}
