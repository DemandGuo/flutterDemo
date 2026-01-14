
import 'package:flutter/material.dart';

class GeneratorDetailPage extends StatelessWidget {
  const GeneratorDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generator Detail'),
      ),
      body: const Center(
        child: Text('Details of the selected generator go here.'),
      ),
    );
  }
}