import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Menu"))),
      body: Center(
        child: ElevatedButton(
          onPressed: () {},
          child: Center(child: Text("Back")),
        ),
      ),
    );
  }
}
