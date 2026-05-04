import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_tutorial/route/app_route_name.dart';

class HomeView extends StatelessWidget {
  final String name;
  final Map<String, dynamic> query;

  const HomeView({super.key, required this.name, required this.query});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Welcome $query"))),
      body: Center(
        child: Column(
          spacing: 32,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [Text("Name:"), Text(query["name"])],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [Text("Age:"), Text(query["age"])],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [Text("City:"), Text(query["city"])],
            ),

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
