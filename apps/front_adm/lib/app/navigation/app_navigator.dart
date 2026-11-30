import 'router_register.dart';

class AppNavigator {
  static Future<dynamic> popAndPush(Type page, {Object? extra}) async {
    final router = RouterRegister.I.router;
    if (router.canPop()) {
      router.pop();
    }
    return router.push(RouterRegister.I.pathFor(page), extra: extra);
  }

  static Future<dynamic> push(Type page, {Object? extra}) async {
    return RouterRegister.I.router.push(
      RouterRegister.I.pathFor(page),
      extra: extra,
    );
  }

  static void pushReplacement(Type page, {Object? extra}) {
    RouterRegister.I.router.go(RouterRegister.I.pathFor(page), extra: extra);
  }

  static void pop({dynamic result}) {
    final router = RouterRegister.I.router;
    if (router.canPop()) {
      router.pop(result);
    }
  }

  static String? get currentRoute => RouterRegister.I.router.state.fullPath;
}
