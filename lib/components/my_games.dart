import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MyGames extends StatelessWidget {
  final String gameName;
  final DateTime gameTime;
  final String gameCategory;
  final String gameResult;
  final Function()? onTap;
  // final Color firstTeamColor;
  // final Color secondTeamColor;

  const MyGames({
    super.key,
    required this.gameName,
    required this.gameTime,
    required this.gameCategory,
    required this.gameResult,
    this.onTap,
    // required this.firstTeamColor,
    // required this.secondTeamColor,
  });

  String get timeOfGame => DateFormat.jm().format(gameTime);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 100,
        width: double.infinity,
        padding: EdgeInsets.all(
          10,
        ),
        margin: EdgeInsets.only(
          bottom: 10,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(
                context,
              ).colorScheme.surface,
              Theme.of(
                context,
              ).colorScheme.surface,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          // color: Theme.of(
          //   context,
          // ).colorScheme.primary,
          borderRadius: BorderRadius.circular(
            12,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  gameName,
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  timeOfGame,
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  gameCategory,
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  gameResult,
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
