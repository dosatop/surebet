import 'package:flutter/material.dart';

class MyCodes extends StatelessWidget {
  const MyCodes({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "XCDSN3",
            style: TextStyle(
              fontSize: 22,
              color: Theme.of(
                context,
              ).colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "2 odds",
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(
                context,
              ).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "9:00pm",
            style: TextStyle(
              color: Theme.of(
                context,
              ).colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
