import 'package:flutter/material.dart';

class MyStatelessWidget extends StatelessWidget {
  const MyStatelessWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateless Widget Example'),
      ),
      body: const Center(
        child: Text(
          'Hello! I am a Stateless Widget.',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
