import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/widgets/async_value_view.dart';
import '../features/shared/data/providers.dart';
import 'router.dart';
import 'theme.dart';

class EatWiseApp extends ConsumerWidget {
  const EatWiseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bootstrap = ref.watch(appBootstrapProvider);
    return MaterialApp.router(
      title: '今天吃什么 EatWise',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      routerConfig: appRouter,
      builder: (context, child) {
        return bootstrap.when(
          data: (_) => child ?? const SizedBox.shrink(),
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (error, stack) => Scaffold(
            body: EmptyState(
              title: '初始化失败',
              subtitle: '$error',
              icon: Icons.error_outline,
            ),
          ),
        );
      },
    );
  }
}
