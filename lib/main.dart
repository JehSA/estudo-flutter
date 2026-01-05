import 'package:flutter/material.dart';
import 'package:my_app_flutter/modules/auth/controllers/auth.controller.dart';
import 'package:my_app_flutter/modules/auth/screens/auth_gate_page.dart';
import 'package:provider/provider.dart';

import 'app/home_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthController())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Estudos em Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: AuthGatePage(appWidget: (context) => const HomePage()),
    );
  }
}
