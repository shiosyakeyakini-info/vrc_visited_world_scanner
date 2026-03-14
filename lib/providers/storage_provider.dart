import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_sqflite/riverpod_sqflite.dart';

part 'storage_provider.g.dart';

/// アプリ全体で共有する SQLite ストレージ。
/// Riverpod の persist() API に渡すインスタンスはここから取得する。
@riverpod
Future<JsonSqFliteStorage> storage(Ref ref) async {
  final dir = await getApplicationSupportDirectory();
  return JsonSqFliteStorage.open(
    path.join(dir.path, 'riverpod.db'),
  );
}
