import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:surebet/components/booking_card.dart';

class BetGamePage extends StatelessWidget {
  final Map? gameDetails;

  const BetGamePage({
    super.key,
    this.gameDetails,
  });

  String get gameTime {
    final rawTime = gameDetails?["time"];
    if (rawTime == null) return "Unknown Time";

    try {
      final utcTime = DateTime.parse(rawTime);
      final localTime = utcTime.toLocal();
      return DateFormat.jm().format(localTime); // e.g., "6:00 PM"
    } catch (e) {
      return "Invalid Time";
    }
  }

  List get teamName {
    final rawGame = gameDetails?["name"];
    if (rawGame == null) return ["Unknown Teams"];

    try {
      List<String> teams = rawGame.split(" vs ");
      return teams;
    } catch (e) {
      return ["Invalid Game"];
    }
  }

  String get gameName => gameDetails!["name"];
  String get gameLeague => gameDetails!["league"];
  String get sport => gameDetails!["sport"];
  String get country => gameDetails!["country"];
  String get competition => gameDetails!["competition"];
  List<Map<String, String>> get predictions =>
      (gameDetails!['predictions'] as List)
          .map((item) => Map<String, String>.from(item))
          .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          gameName,
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 150,
            padding: const EdgeInsets.symmetric(
              horizontal: 25.0,
              vertical: 10.0,
            ),
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.surface,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 30,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Text(
                        sport,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(
                            context,
                          ).colorScheme.secondary,
                        ),
                      ),
                      Text(
                        "-",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        country,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(
                            context,
                          ).colorScheme.secondary,
                        ),
                      ),
                      Text(
                        "-",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        competition,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(
                            context,
                          ).colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 5,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(
                          "0",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(
                              context,
                            ).colorScheme.secondary,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          teamName[0],
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            // color: Theme.of(
                            //   context,
                            // ).colorScheme.secondary,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          gameTime,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          teamName[1],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            // color: Theme.of(
                            //   context,
                            // ).colorScheme.secondary,
                          ),
                        ),
                      ),
                      Expanded(
                        // flex: 1,
                        child: Text(
                          "0",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(
                              context,
                            ).colorScheme.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 0.0,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.onSecondary,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        "Predictions",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          // color: Theme.of(
                          //   context,
                          // ).colorScheme.surface,
                        ),
                      ),
                    ),
                    SizedBox(
                      // height: 500,
                      child: BookingCard(
                        predictions: predictions,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
