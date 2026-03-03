import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/core/routes_config/nav_helper.dart';
import 'package:flutter_application_1/utils/app_button.dart';
import 'package:flutter_application_1/utils/app_scaffold.dart';
import 'package:flutter_application_1/src/core/routes_config/routes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Column(
        children: [
          Center(
            child: Text(
              "Splash Screen",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
          ),
          AppButton(
            title: "Next",
            onPressed: () {
              openScreen(Routes.loginScreen, clearOldStacks: true);
            },
          ),
        ],
      ),
    );
  }
}
