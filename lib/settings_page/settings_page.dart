import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vrc_visited_world_scanner/providers/scan_settings_notifier.dart';
import 'package:vrc_visited_world_scanner/providers/world_cache_notifier.dart';

/// スキャン設定・キャッシュ管理ページ
@RoutePage()
class SettingsPage extends HookConsumerWidget {
  /// スキャン設定・キャッシュ管理ページ
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(scanSettingsProvider).value;

    final scanPathCtrl = useTextEditingController(
      text: settings?.scanPath ?? '',
    );

    // settings が変わったときにコントローラーを同期
    ref.listen(scanSettingsProvider, (_, next) {
      final s = next.value;
      if (s == null) return;
      if (scanPathCtrl.text != (s.scanPath ?? '')) {
        scanPathCtrl.text = s.scanPath ?? '';
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('設定')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // スキャンパス設定
          Text('スキャン対象パス', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          TextField(
            controller: scanPathCtrl,
            decoration: const InputDecoration(
              hintText: '空欄 = VRChat デフォルト (~/Pictures/VRChat)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => unawaited(
                  ref.read(scanSettingsProvider.notifier).setScanPath(null),
                ),
                child: const Text('デフォルトに戻す'),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: () {
                  final p = scanPathCtrl.text.trim();
                  unawaited(
                    ref
                        .read(scanSettingsProvider.notifier)
                        .setScanPath(p.isEmpty ? null : p),
                  );
                },
                child: const Text('保存'),
              ),
            ],
          ),
          const Divider(height: 32),
          // キャッシュ管理
          Text('キャッシュ', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text('ワールドデータキャッシュを削除'),
            subtitle: const Text('次回起動時に API から再取得されます'),
            onTap: () => _confirmClearCache(context, ref),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmClearCache(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('キャッシュを削除'),
        content: const Text('ワールドの詳細データ（サムネイルなど）のキャッシュを削除します。よろしいですか？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('キャンセル'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('削除'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await ref.read(worldCacheProvider.notifier).clearCache();
    }
  }
}
