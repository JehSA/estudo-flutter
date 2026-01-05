import 'package:flutter/material.dart';
import 'package:my_app_flutter/modules/auth/controllers/auth.controller.dart';
import 'package:my_app_flutter/modules/auth/screens/auth_page.dart';
import 'package:provider/provider.dart';

class AuthGatePage extends StatelessWidget {
  final WidgetBuilder appWidget;

  const AuthGatePage({super.key, required this.appWidget});

  @override
  Widget build(BuildContext context) {
    AuthController authController = context.watch<AuthController>();

    if (!authController.isAuthenticated) {
      return const AuthPage();
    }

    return appWidget(context);
  }
}
