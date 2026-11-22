import 'package:flutter/material.dart';

void main() {
  String name = "No name";
  int age = 20;
  print("Name: $name, Age: $age");
  print("Hello World!");
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
