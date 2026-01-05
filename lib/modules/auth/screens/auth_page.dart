import 'package:flutter/material.dart';
import 'package:my_app_flutter/modules/auth/controllers/auth.controller.dart';
import 'package:provider/provider.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<AuthController>().login(
                  'Jefferson Almeida',
                  'jefferson@teste.com',
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
