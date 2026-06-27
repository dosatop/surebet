import 'package:flutter/material.dart';

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Games Page"),
      ),
      body: Center(
        child: Text(
          "Games Page",
        ),
      ),
    );
  }
}
