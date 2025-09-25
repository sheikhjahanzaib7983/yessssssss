import 'package:flutter/material.dart';

class BulkScreen extends StatelessWidget {
  const BulkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bulk Generate'),
      ),
      body: const Center(
        child: Text('Bulk Generation Screen'),
      ),
    );
  }
}
