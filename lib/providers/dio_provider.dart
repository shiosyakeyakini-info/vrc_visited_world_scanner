import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

/// アプリ全体で共有する Dio インスタンス。
/// PrettyDioLogger でリクエスト／レスポンスをコンソールに出力する。
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  return Dio(
    BaseOptions(
      baseUrl: 'https://api.vrchat.cloud/api/1',
      headers: {
        'User-Agent': 'VRCVisitedWorldScanner/1.0 blues@github',
      },
    ),
  )..interceptors.add(PrettyDioLogger(requestHeader: true));
}
