// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app_v2/core/app_states.dart';
import 'package:weather_app_v2/router/router.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppStates(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      routerConfig: AppRouter.router,
    );
  }
}
