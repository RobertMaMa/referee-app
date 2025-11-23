import 'package:flutter/material.dart';
import 'config/router_config.dart';

class RefereeApp extends StatelessWidget {
  const RefereeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '裁判应用',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}

