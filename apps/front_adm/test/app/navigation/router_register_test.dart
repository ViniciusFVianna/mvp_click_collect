import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:front_adm/app/navigation/router_register.dart';
import 'package:front_adm/presenter/auth/page/auth_page.dart';
import 'package:front_adm/presenter/home/page/home_page.dart';
import 'package:front_adm/presenter/splash/page/splash_page.dart';

void main() {
  group('RouterRegister Test', () {
    test('deve ser um singleton', () {
      final instance1 = RouterRegister.I;
      final instance2 = RouterRegister.I;
      expect(identical(instance1, instance2), isTrue);
    });

    test('deve registrar rotas e construir GoRouter', () {
      final register = RouterRegister.I;
      register();

      final router = register.router;
      expect(router, isNotNull);
      expect(identical(router, register.router), isTrue);
      expect(register.globalContext, isA<GlobalKey<NavigatorState>>());
      expect(register.routes.whereType<GoRoute>().map((route) => route.path), [
        '/splash',
        '/login',
        '/home',
      ]);
      expect(register.pathFor(SplashPage), '/splash');
      expect(register.pathFor(AuthPage), '/login');
      expect(register.pathFor(HomePage), '/home');
    });
  });
}
