import 'dart:convert';
import 'dart:isolate';

import 'package:file/file.dart';
import 'package:file/local.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vrc_visited_world_scanner/app_logger.dart';
import 'package:vrc_visited_world_scanner/providers/scan_settings_notifier.dart';
import 'package:xml/xml.dart';

part 'world_scan_provider.freezed.dart';
part 'world_scan_provider.g.dart';

final Logger _log = appLogger('WorldScan');

/// VRChat のワールド情報（スキャン結果）
@freezed
abstract class World with _$World {
  /// VRChat のワールド情報を生成する
  const factory World({
    /// VRChatワールドID (例: wrld_xxxx-xxxx)
    required String id,

    /// ワールドの表示名
    required String name,

    /// このワールドを最後に訪れた日時
    required DateTime visitedAt,
  }) = _World;

  /// JSON からデシリアライズする
  factory World.fromJson(Map<String, dynamic> json) => _$WorldFromJson(json);
}

/// ウィジェットテストで DI できるようにファイルシステムをプロバイダーで提供する
@riverpod
FileSystem fileSystem(Ref ref) => const LocalFileSystem();

/// VRChat 写真のデフォルトパス (Windows: ~/Pictures/VRChat)
Future<String> _defaultVrchatPath() async {
  final docs = await getApplicationDocumentsDirectory();
  return path.join(docs.path, '..', 'Pictures', 'VRChat');
}

/// PNG ファイルから XMP 文字列を抽出する。
///
/// PNG フォーマット: 8バイトシグネチャ + チャンク列
/// チャンク: length(4BE) + name(4) + data(length) + crc(4)
/// 同期 I/O で先頭から走査し、iTXt(XMP) が見つかった時点で打ち切る。
/// XMP は PNG 先頭付近に埋め込まれるため大半のファイルは数KBで完了する。
@visibleForTesting
String? extractXmpFromFile(File file) {
  const pngSignature = [137, 80, 78, 71, 13, 10, 26, 10];
  const xmpKeyword = 'XML:com.adobe.xmp';

  try {
    final raf = file.openSync();
    try {
      // シグネチャ確認
      final sig = raf.readSync(8);
      for (var i = 0; i < 8; i++) {
        if (sig[i] != pngSignature[i]) return null;
      }

      final header = Uint8List(8);
      while (raf.readIntoSync(header) == 8) {
        final length = (header[0] << 24) |
            (header[1] << 16) |
            (header[2] << 8) |
            header[3];

        final c0 = header[4];
        final c1 = header[5];
        final c2 = header[6];
        final c3 = header[7];

        // IEND または IDAT に達したら XMP なし（iTXt は IDAT より前に来るべき）
        if (c0 == 73 && c1 == 69 && c2 == 78 && c3 == 68) break; // IEND
        if (c0 == 73 && c1 == 68 && c2 == 65 && c3 == 84) break; // IDAT

        // チャンク名が 'iTXt' か確認
        if (c0 != 105 || c1 != 84 || c2 != 88 || c3 != 116) {
          raf.setPositionSync(raf.positionSync() + length + 4);
          continue;
        }

        // iTXt チャンクを読む
        final data = raf.readSync(length);

        // keyword\0 compFlag compMethod langTag\0 transKeyword\0 text
        var i = 0;
        while (i < data.length && data[i] != 0) {
          i++;
        }
        if (i >= data.length) break;

        final keyword = latin1.decode(data.sublist(0, i));
        if (keyword != xmpKeyword) continue;

        i++; // null terminator
        final compressionFlag = data[i++];
        i++; // compression method
        while (i < data.length && data[i] != 0) {
          i++; // language tag
        }
        i++;
        while (i < data.length && data[i] != 0) {
          i++; // translated keyword
        }
        i++;

        if (compressionFlag != 0) break; // 圧縮には未対応
        return utf8.decode(data.sublist(i));
      }
    } finally {
      raf.closeSync();
    }
  } on Exception {
    // パース失敗は無視
  }
  return null;
}

const _vrcNs = 'http://ns.vrchat.com/vrc/1.0/';
const _xmpNs = 'http://ns.adobe.com/xap/1.0/';
const _rdfNs = 'http://www.w3.org/1999/02/22-rdf-syntax-ns#';

/// XMP 文字列から VRChat ワールド情報を抽出する
@visibleForTesting
(String worldId, String worldName, String? createDate)? parseVrcXmp(
  String xmpXml,
) {
  try {
    final doc = XmlDocument.parse(xmpXml);
    for (final desc in doc.findAllElements('Description', namespace: _rdfNs)) {
      final worldId =
          desc.getAttribute('WorldID', namespace: _vrcNs) ??
          desc
              .findElements('WorldID', namespace: _vrcNs)
              .firstOrNull
              ?.innerText;
      if (worldId == null || worldId.isEmpty) continue;

      final worldName =
          desc.getAttribute('WorldDisplayName', namespace: _vrcNs) ??
          desc
              .findElements('WorldDisplayName', namespace: _vrcNs)
              .firstOrNull
              ?.innerText ??
          worldId;

      final createDate =
          desc.getAttribute('CreateDate', namespace: _xmpNs) ??
          desc
              .findElements('CreateDate', namespace: _xmpNs)
              .firstOrNull
              ?.innerText;

      return (worldId, worldName, createDate);
    }
  } on XmlException {
    // XML パース失敗は無視
  }
  return null;
}

/// ファイル名から日時を推定する (フォールバック用)
/// VRChat_2025-08-29_12-00-00.000_1920x1080.png 形式
DateTime? _parseDateFromFilename(String filename) {
  final name = path.basename(filename);
  final re = RegExp(r'VRChat_(\d{4}-\d{2}-\d{2})_(\d{2}-\d{2}-\d{2}\.\d+)');
  final m = re.firstMatch(name);
  if (m == null) return null;
  try {
    return DateTime.parse('${m.group(1)!}T${m.group(2)!.replaceAll('-', ':')}');
  } on FormatException {
    return null;
  }
}

/// ファイルパスのリストから World リストを返す（Isolate で実行）。
List<World> _scanFiles(List<String> filePaths) {
  final worldMap = <String, World>{};
  for (final filePath in filePaths) {
    try {
      final file = const LocalFileSystem().file(filePath);
      final xmp = extractXmpFromFile(file);
      if (xmp == null) continue;

      final parsed = parseVrcXmp(xmp);
      if (parsed == null) continue;
      final (worldId, worldName, rawDate) = parsed;

      final visitedAt =
          (rawDate != null ? DateTime.tryParse(rawDate) : null) ??
          _parseDateFromFilename(filePath) ??
          file.statSync().modified;

      final existing = worldMap[worldId];
      if (existing == null || visitedAt.isAfter(existing.visitedAt)) {
        worldMap[worldId] = World(
          id: worldId,
          name: worldName,
          visitedAt: visitedAt,
        );
      }
    } on Exception {
      // パース失敗は無視
    }
  }
  return worldMap.values.toList();
}

/// VRChat 写真ディレクトリをスキャンしてワールド一覧を返す。
/// 日付ディレクトリ単位で中間結果を yield し、UI に逐次反映する。
/// 同じワールドの複数写真は最新の visitedAt だけ保持し、降順でソートして返す。
@riverpod
Stream<List<World>> worldScan(Ref ref) async* {
  final settings = await ref.watch(scanSettingsProvider.future);
  final fs = ref.watch(fileSystemProvider);

  final scanPath = settings.scanPath ?? await _defaultVrchatPath();
  final baseDir = fs.directory(scanPath);

  if (!await baseDir.exists()) {
    yield [];
    return;
  }

  final dateDirs = <Directory>[];
  await for (final entry in baseDir.list()) {
    if (entry is Directory) dateDirs.add(entry);
  }
  _log.info('scan start: ${dateDirs.length} dirs in $scanPath');

  final worldMap = <String, World>{};

  for (final dateDir in dateDirs) {
    final dirName = path.basename(dateDir.path);
    final sw = Stopwatch()..start();

    final filePaths = <String>[];
    await for (final entry in dateDir.list()) {
      if (entry is File && entry.path.toLowerCase().endsWith('.png')) {
        filePaths.add(entry.path);
      }
    }

    final dirWorlds = await Isolate.run(() => _scanFiles(filePaths));

    _log.info(
      'dir $dirName: ${filePaths.length} files, ${dirWorlds.length} worlds'
      ' (${sw.elapsedMilliseconds}ms)',
    );

    var updated = false;
    for (final w in dirWorlds) {
      final existing = worldMap[w.id];
      if (existing == null || w.visitedAt.isAfter(existing.visitedAt)) {
        worldMap[w.id] = w;
        updated = true;
      }
    }

    if (updated) {
      yield worldMap.values.toList()
        ..sort((a, b) => b.visitedAt.compareTo(a.visitedAt));
    }
  }

  _log.info('scan complete: ${worldMap.length} worlds');

  // 全ディレクトリ処理後に最終結果を yield
  yield worldMap.values.toList()
    ..sort((a, b) => b.visitedAt.compareTo(a.visitedAt));
}
