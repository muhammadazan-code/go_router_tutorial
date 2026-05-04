import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_tutorial/route/app_route_name.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Login"))),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.goNamed(AppRouteName.home);
          },
          child: Text("Go to home"),
        ),
      ),
    );
  }
}
