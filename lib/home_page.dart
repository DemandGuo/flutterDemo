import 'package:demo_android_only_app/main.dart';
import 'package:flutter/material.dart';

class HomePage  extends StatelessWidget {
  const HomePage({super.key, required GeneratorPage child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的主页'),
      ),
      body: const Center(
        child: Text('Welcome to the Home Page!', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}