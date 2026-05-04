import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_tutorial/route/app_route_name.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Home Screen"))),
      body: Center(
        child: Column(
          spacing: 32,
          children: [
            ElevatedButton(
              onPressed: () {
                context.goNamed(AppRouteName.login);
              },
              child: Text("Go to login"),
            ),
            ElevatedButton(
              onPressed: () {
                context.goNamed(AppRouteName.menu);
              },
              child: Text("Go to Menu"),
            ),
          ],
        ),
      ),
    );
  }
}
