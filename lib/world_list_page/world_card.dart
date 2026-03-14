import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vrc_visited_world_scanner/providers/world_cache_notifier.dart';
import 'package:vrc_visited_world_scanner/providers/world_scan_provider.dart';

String _pad(int v) => v.toString().padLeft(2, '0');

/// ワールド一覧の1行を表すカードウィジェット
class WorldCard extends HookConsumerWidget {
  /// ワールド一覧の1行を表すカードウィジェット
  const WorldCard({required this.world, required this.detail, super.key});

  /// スキャンで得たワールド基本情報
  final World world;

  /// API から取得したワールド詳細（未取得の場合は null）
  final VrcWorldDetail? detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 0.3秒後にAPIフェッチ。ウィジェットが破棄されたらキャンセル。
    useEffect(() {
      if (detail != null) return null;
      final timer = Timer(const Duration(milliseconds: 300), () {
        unawaited(
          ref.read(worldCacheProvider.notifier).fetchAndCache(world.id),
        );
      });
      return timer.cancel;
    }, [world.id]);
    final theme = Theme.of(context);
    final dt = world.visitedAt.toLocal();
    final visitedText =
        '${dt.year}/${_pad(dt.month)}/${_pad(dt.day)}'
        ' ${_pad(dt.hour)}:${_pad(dt.minute)}';

    final thumbnailUrl = detail?.thumbnailImageUrl;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => launchUrl(
          Uri.parse('https://vrchat.com/home/world/${world.id}'),
          mode: LaunchMode.externalApplication,
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // サムネイル（上部、固定高）
          Expanded(
            child: thumbnailUrl != null
                ? CachedNetworkImage(
                    imageUrl: thumbnailUrl,
                    httpHeaders: const {
                      'User-Agent': 'VRCVisitedWorldScanner/1.0 blues@github',
                    },
                    fit: BoxFit.cover,
                    placeholder: (ctx, _) => const ColoredBox(
                      color: Colors.black12,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (ctx, url, error) =>
                        const _ThumbnailPlaceholder(),
                  )
                : const _ThumbnailPlaceholder(),
          ),
          // テキスト情報（下部）
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  world.name,
                  style: theme.textTheme.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (detail?.authorName != null) ...[
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 12,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          detail!.authorName!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 12,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      visitedText,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    if (detail?.capacity != null) ...[
                      const SizedBox(width: 8),
                      Icon(
                        Icons.people_outline,
                        size: 12,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${detail!.capacity}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (detail?.releaseStatus != null &&
                        detail!.releaseStatus != 'public') ...[
                      const Spacer(),
                      _StatusChip(status: detail!.releaseStatus!),
                    ],
                  ],
                ),
                if (detail != null) ...[
                  const SizedBox(height: 4),
                  _TagRow(tags: detail!.tags, theme: theme),
                ],
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }
}

/// `private` / `hidden` などのリリース状態を示すチップ
class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (label, color) = switch (status) {
      'private' => ('Private', theme.colorScheme.error),
      'hidden' => ('Hidden', theme.colorScheme.tertiary),
      _ => (status, theme.colorScheme.secondary),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        border: Border.all(color: color.withAlpha(120)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(color: color),
      ),
    );
  }
}

/// `author_tag_` プレフィックスのタグを横スクロールで表示する行
class _TagRow extends StatelessWidget {
  const _TagRow({required this.tags, required this.theme});

  final List<String> tags;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final userTags = tags
        .where((t) => t.startsWith('author_tag_'))
        .map((t) => t.replaceFirst('author_tag_', ''))
        .toList();
    if (userTags.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 20,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: userTags.length,
        separatorBuilder: (_, _) => const SizedBox(width: 4),
        itemBuilder: (_, i) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            userTags[i],
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSecondaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}

/// サムネイルがない場合のプレースホルダー
class _ThumbnailPlaceholder extends StatelessWidget {
  const _ThumbnailPlaceholder();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.public, size: 40)),
    );
  }
}
