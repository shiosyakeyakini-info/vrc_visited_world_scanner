# CLAUDE.md

このファイルは、Claude Code (claude.ai/code) がこのリポジトリで作業する際のガイドを提供します。

## プロジェクト概要

VRChatの写真を解析して訪れたワールドの情報を抽出し、リストとして表示するFlutterデスクトップ/Webアプリ。FVM（Flutter Version Manager）でFlutter 3.41.4に固定。

## 要件

1. **写真メタデータのスキャン**: VRChatの写真からワールド名とIDをEXIF/メタデータで抽出する（VRChat 2025/8/29以降のアップデートで対応）。
2. **VRChat API連携**: ワールドIDを使ってVRChat APIからワールドの詳細情報を取得する：
   ```
   GET https://vrchat.com/api/1/worlds/{worldId}
   ```
3. **表示**: サムネイル画像とワールド情報を時系列順に表示する。
4. **スキャンパスの永続化**: スキャン対象パスを設定・保存できるようにする。サムネイル画像はキャッシュし、キャッシュの削除もできるようにする。
5. **ワールドデータの永続化**: 取得したワールドデータをローカルに保持する。

## 実装方針

- **freezed** で不変なデータモデルを定義する。
- **Riverpod**（コード生成あり）で状態管理を行う。Reactのatomのようにシンプルな構造を目指し、リポジトリ層やユースケース層は作らない。
- **Riverpod 3.0+ Storage**（`persist()` API + `riverpod_sqflite`）でワールドデータや設定をローカルに永続化する。
  - `JsonSqFliteStorage` は FutureProvider で一度だけ初期化し、永続化が必要なプロバイダー間で共有する。
  - Notifier の `build` メソッド内で `await persist(storage: storageRef, ...)` を呼ぶことで、透過的な読み書きが可能になる。
  - 参考: [Riverpod offline docs](https://github.com/rrousselgit/riverpod/blob/master/website/docs/concepts2/offline.mdx)

## アーキテクチャ

- **状態管理**: Riverpod 3.x（コード生成）。`riverpod_annotation` + `riverpod_generator` でアノテーションを付けて `build_runner` で生成。
- **UIフック**: `flutter_hooks` + `hooks_riverpod` でReactスタイルのフックをウィジェットで使用。
- **ルーティング**: `auto_route` で宣言的なナビゲーションを実現。
- **データモデル**: `freezed` で不変な値オブジェクトを定義。
- **永続化**: `riverpod_sqflite`（Riverpod 3.0+ Storage API）— リポジトリ層は設けない。
- **Lint**: `very_good_analysis` + `riverpod_lint`（`analysis_options.yaml` 経由）。
- **テーマ**: Material Design 3、シードカラー（deep purple）による `ColorScheme`。

## 主要ファイル

- `lib/main.dart` — アプリのエントリーポイント（sqflite_common_ffi 初期化含む）
- `lib/router/app_router.dart` — ルート定義（`auto_route`）
- `lib/models/world.dart` — `World` freezedモデル
- `lib/models/scan_settings.dart` — `ScanSettings` freezedモデル
- `lib/providers/storage_provider.dart` — `JsonSqFliteStorage` の初期化プロバイダー
- `lib/providers/scan_settings_notifier.dart` — スキャン設定の管理・永続化（`scanSettingsProvider`）
- `lib/providers/world_scan_provider.dart` — PNGのXMPメタデータ解析とワールドスキャン（`worldScanProvider`）
- `lib/providers/world_cache_notifier.dart` — VRChat APIキャッシュ・`worldListProvider`（`worldCacheProvider`）
- `lib/world_list_page/world_list_page.dart` — メインページのUI
- `lib/world_list_page/world_card.dart` — ワールドカードウィジェット
- `lib/settings_page/settings_page.dart` — 設定ページ
- `pubspec.yaml` — 依存関係とプロジェクト設定
- `.fvmrc` — Flutterバージョン固定（`3.41.4`）
- `analysis_options.yaml` — Dartアナライザー/Lintルール

## 実装済み機能

- PNG iTXt チャンク（`XML:com.adobe.xmp`）からVRChat XMPメタデータを抽出
  - `vrc:WorldID`・`vrc:WorldDisplayName`（ns: `http://ns.vrchat.com/vrc/1.0/`）
  - `xmp:CreateDate`（ns: `http://ns.adobe.com/xap/1.0/`）
  - フォールバック: ファイル名から日時を推定
- `worldScanProvider` — スキャンパスを走査、worldId で重複排除（最新 visitedAt を残す）
- `worldCacheProvider` — VRChat API でワールド詳細を取得・SQLite に永続化
- `worldListProvider` — スキャン結果とキャッシュをマージして返す
- `scanSettingsProvider` — スキャンパスと認証クッキーを SQLite に永続化
- 設定ページ（スキャンパス・認証クッキー・キャッシュ削除）
- サムネイル表示（`CachedNetworkImage`）

## 生成されるプロバイダー名

riverpod_generator によって生成されるプロバイダー名は `*NotifierProvider` ではなく `*Provider` 形式：

| クラス/関数 | 生成されるプロバイダー |
|---|---|
| `ScanSettingsNotifier` | `scanSettingsProvider` |
| `WorldCacheNotifier` | `worldCacheProvider` |
| `worldList` 関数 | `worldListProvider` |
| `storage` 関数 | `storageProvider` |

## コマンド一覧

Flutterコマンドはすべて `fvm flutter` 経由で実行すること：

```bash
fvm flutter pub get                    # 依存関係のインストール
fvm flutter analyze                    # Lint・静的解析の実行
fvm flutter test                       # 全テストの実行
fvm flutter test test/widget_test.dart # 特定テストファイルの実行
fvm flutter run -d windows             # Windowsで実行
fvm flutter run -d chrome              # Webで実行
fvm flutter build windows              # Windows向けビルド
```

コード生成（freezed・Riverpodプロバイダー・auto_route）：
```bash
fvm dart run build_runner build --delete-conflicting-outputs   # 一回だけ生成
fvm dart run build_runner watch --delete-conflicting-outputs   # ウォッチモード
```
