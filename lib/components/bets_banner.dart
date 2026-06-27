import 'package:flutter/material.dart';

class RecommendedBets extends StatelessWidget {
  final String image;

  const RecommendedBets({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Text(
          "Weekend Acca Special: 12.50 Odds",
          style: TextStyle(
              color: Theme.of(
                context,
              ).colorScheme.surface,
              fontSize: 18),
        ),
      ),
    );
  }
}
