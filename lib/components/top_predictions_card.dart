import 'package:flutter/material.dart';

class PredictionCard extends StatelessWidget {
  final String team1;
  final String team2;
  final String odds1;
  final String odds2;
  final int confidence;
  final String buttonText;
  final bool highlight;

  const PredictionCard({
    super.key,
    required this.team1,
    required this.team2,
    required this.odds1,
    required this.odds2,
    required this.confidence,
    required this.buttonText,
    this.highlight = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("CONFIDENCE SCORE"),
                Text("$confidence%",
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 12),

            // Teams
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(team1),
                Text(odds1),
              ],
            ),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(team2),
                Text(odds2),
              ],
            ),

            SizedBox(height: 16),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: highlight ? Colors.red : Colors.grey,
                minimumSize: Size(double.infinity, 45),
              ),
              onPressed: () {},
              child: Text(buttonText),
            )
          ],
        ),
      ),
    );
  }
}
