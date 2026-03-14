import 'package:auto_route/auto_route.dart';
import 'package:vrc_visited_world_scanner/settings_page/settings_page.dart';
import 'package:vrc_visited_world_scanner/world_list_page/world_list_page.dart';

part 'app_router.gr.dart';

/// アプリのルーターを定義するクラス
@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: WorldListRoute.page, initial: true),
        AutoRoute(page: SettingsRoute.page),
      ];
}
