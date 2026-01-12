import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final day = 5;
  final String name = 'Aniket';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("MY STORE"),
      ),
      body: Container(
        color: Colors.amber,
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [Text("Welcome to flutter learing day $day with $name")],
        ),
      ),
    );
  }
}
