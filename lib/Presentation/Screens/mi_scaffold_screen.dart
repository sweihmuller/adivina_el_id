import 'package:flutter/material.dart';

class MiScaffoldScreen extends StatelessWidget {
  const MiScaffoldScreen({
    super.key,
    required this.body,
    required this.title,
    required backButton,
  });

  final Widget body;
  final String title;
  final bool backButton = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: backButton
            ? IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_back),
              )
            : null,
      ),
      body: body,
    );
  }
}
