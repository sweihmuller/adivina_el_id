import 'package:flutter/material.dart';

class MiScaffoldScreen extends StatelessWidget {
  const MiScaffoldScreen({
    super.key,
    required this.body,
    required this.title,
  });

  final Widget body;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [Icon(Icons.arrow_back)],
      ),
      body: body,
    );
  }
}
