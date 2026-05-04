import 'package:flutter/material.dart';
import 'package:go_router_tutorial/route/app_route.dart';

void main() {
  runApp(const MyApp());
}

final isLoggedIn = true;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(appBarTheme: AppBarTheme(backgroundColor: Colors.blue)),
      routerConfig: appRouter,
    );
  }
}
