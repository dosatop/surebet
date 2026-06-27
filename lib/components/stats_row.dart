import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  Widget statCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        // padding: EdgeInsets.all(),
        // margin: EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          // boxShadow: [
          //   BoxShadow(
          //     // color: Theme.of(BuildContext context,).colorScheme.onSurface,
          //     color: const Color.fromARGB(255, 142, 142, 142),
          //     blurRadius: 3,
          //     offset: Offset(0, 0), // X, Y
          //   )
          // ]
        ),
        child: Card(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontSize: 12)),
                    // SizedBox(height: 6),
                    Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(icon, color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: double.infinity,
      child: Column(
        spacing: 5,
        children: [
          statCard("ACTIVE BETS", "14", Icons.rocket),
          statCard("WIN RATE", "78.4%", Icons.trending_up),
        ],
      ),
    );
  }
}
