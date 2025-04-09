import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app_v2/router/router.dart';
import 'package:weather_app_v2/user_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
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
