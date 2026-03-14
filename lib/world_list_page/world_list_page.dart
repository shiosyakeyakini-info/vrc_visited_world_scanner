import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vrc_visited_world_scanner/providers/world_cache_notifier.dart';
import 'package:vrc_visited_world_scanner/providers/world_scan_provider.dart';
import 'package:vrc_visited_world_scanner/router/app_router.dart';
import 'package:vrc_visited_world_scanner/world_list_page/world_card.dart';

/// 訪れたワールドの一覧を表示するページ
@RoutePage()
class WorldListPage extends ConsumerWidget {
  /// 訪れたワールドの一覧を表示するページ
  const WorldListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scanAsync = ref.watch(worldScanProvider);
    final cache = ref.watch(worldCacheProvider).value ?? {};

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'VRCVisitedWorldScanner - 写真フォルダからスキャンして行ったことあるワールドを出すやーつ',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: '設定',
            onPressed: () => context.pushRoute(const SettingsRoute()),
          ),
        ],
      ),
      body: switch (scanAsync) {
        AsyncLoading() => const Center(child: CircularProgressIndicator()),
        AsyncError(:final error) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 8),
              Text('スキャン中にエラーが発生しました:\n$error'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => ref.invalidate(worldScanProvider),
                child: const Text('再試行'),
              ),
            ],
          ),
        ),
        AsyncData(:final value) when value.isEmpty => const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.photo_library_outlined, size: 64),
              SizedBox(height: 16),
              Text(
                'ワールドが見つかりませんでした。\n設定からスキャン対象パスを確認してください。',
              ),
            ],
          ),
        ),
        AsyncData(:final value) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(worldScanProvider);
            await ref.read(worldScanProvider.future);
          },
          child: GridView.extent(
            maxCrossAxisExtent: 280,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.0,
            padding: const EdgeInsets.all(12),
            children: [
              for (var i = 0; i < value.length; i++)
                WorldCard(
                  world: value[i],
                  detail: cache[value[i].id],
                ),
            ],
          ),
        ),
      },
    );
  }
}
