import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/core/routes_config/nav_observer.dart';
import 'package:flutter_application_1/src/core/routes_config/routes.dart';
import 'package:flutter_application_1/src/feature/onboarding/presentation/screen/splash_screen.dart';
import 'package:go_router/go_router.dart';
class NavHelper {
  static final router = GoRouter(
    initialLocation: Routes.defaultRoute,
    routes: [
      GoRoute(
        path: Routes.defaultRoute,
        builder: (context, state) => const SplashScreen(),
      ),
    ],
  );
}
void openScreen(String routeName, {bool clearOldStacks = false, dynamic args}) {
  final ctx = NavObserver.getCtx();
  if (ctx == null) {
    debugPrint('Navigation context is null. Cannot navigate to $routeName');
    return;
  }

  if (clearOldStacks) {
    ctx.goNamed(routeName, extra: args); // Replaces the stack
  } else {
    ctx.pushNamed(routeName, extra: args); // Adds to the stack
  }
}
