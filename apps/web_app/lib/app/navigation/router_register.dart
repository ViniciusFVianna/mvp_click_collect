import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'router_base.dart';
import '../../presenter/splash/routes/splash_routes.dart';
import '../../presenter/auth/routes/auth_routes.dart';
import '../../presenter/home/routes/home_routes.dart';
import '../../presenter/product_detail/routes/product_detail_routes.dart';
import '../../presenter/store_selector/routes/store_selector_routes.dart';
import '../../presenter/checkout/routes/checkout_routes.dart';
import '../../presenter/order_success/routes/order_success_routes.dart';

typedef PageBuilder<T extends Widget, E> = T Function(E? extra);

class RouterRegister {
  RouterRegister._();
  static RouterRegister? _instance;
  static RouterRegister get I => _instance ??= RouterRegister._();

  final List<RouteBase> routes = [];
  final List<RouterBase> routers = [];
  final Map<Type, String> routePaths = {};
  final GlobalKey<NavigatorState> globalContext = GlobalKey<NavigatorState>();

  late final GoRouter router = GoRouter(
    navigatorKey: globalContext,
    initialLocation: '/splash',
    routes: routes,
    redirect: (_, state) =>
        routePaths.values.contains(state.uri.path) ? null : '/splash',
  );

  void add<T>(PageBuilder pageBuilder, {required String path}) {
    routePaths[T] = path;
    routes.add(
      GoRoute(path: path, builder: (_, state) => pageBuilder(state.extra)),
    );
  }

  String pathFor(Type page) {
    final path = routePaths[page];
    if (path == null) {
      throw StateError('No route registered for $page');
    }
    return path;
  }

  void register() {
    routers.add(SplashRoutes());
    routers.add(AuthRoutes());
    routers.add(HomeRoutes());
    routers.add(ProductDetailRoutes());
    routers.add(StoreSelectorRoutes());
    routers.add(CheckoutRoutes());
    routers.add(OrderSuccessRoutes());
  }

  void call() {
    routes.clear();
    routers.clear();
    routePaths.clear();
    register();

    for (var router in routers) {
      router();
    }
    routers.clear();
  }
}
