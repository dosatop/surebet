import 'package:flutter/material.dart';

class BookingCard extends StatelessWidget {
  final List<Map<String, String>> predictions;

  const BookingCard({super.key, required this.predictions,});
  // final List<Map<String, String>> footballBets = [
  //   {'Category': 'Match Winner (1X2)', 'Result': 'Home Win'},
  //   {'Category': 'Both Teams to Score (BTTS)', 'Result': 'Yes'},
  //   {'Category': 'Over/Under 2.5 Goals', 'Result': 'Over 2.5'},
  //   {'Category': 'Correct Score', 'Result': '2-1'},
  //   {'Category': 'Half-Time/Full-Time', 'Result': 'Draw/Home'},
  //   {'Category': 'First Team to Score', 'Result': 'Away'},
  //   {'Category': 'Double Chance', 'Result': '1X'},
  //   {'Category': 'Draw No Bet', 'Result': 'Home'},
  //   {'Category': 'Number of Corners', 'Result': 'Over 10.5'},
  //   {'Category': 'Yellow Cards', 'Result': 'Under 4.5'},
  //   {'Category': 'Anytime Goalscorer', 'Result': 'Player A'},
  //   {'Category': 'Team to Win to Nil', 'Result': 'Away'},
  //   {'Category': 'Winning Margin', 'Result': 'Home by 1 goal'},
  //   {'Category': 'Odd/Even Total Goals', 'Result': 'Even'},
  //   {'Category': 'Clean Sheet – Home', 'Result': 'Yes'},
  //   {'Category': 'Clean Sheet – Away', 'Result': 'No'},
  //   {'Category': 'Total Shots on Target', 'Result': 'Over 7.5'},
  //   {'Category': 'Home Team Total Goals', 'Result': 'Over 1.5'},
  //   {'Category': 'Away Team Total Goals', 'Result': 'Under 1.5'},
  //   {'Category': 'Match Events – Red Card', 'Result': 'No'},
  // ];

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.all(12),
      // margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: SizedBox(
        // height: 400, // Limit height so it can scroll vertically
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Table(
            border: TableBorder.all(color: Colors.grey),
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                decoration: const BoxDecoration(color: Colors.black12),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Center(
                      child: Text(
                        'Category',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Center(
                      child: Text(
                        'Result',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              ...predictions.map((bet) {
                return TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Center(
                        child: Text(
                          bet['Category']!,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Center(
                        child: Text(
                          bet['Result']!,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
