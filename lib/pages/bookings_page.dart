import 'package:flutter/material.dart';
import 'package:surebet/components/my_codes.dart';

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          MyCodes(),
          MyCodes(),
          MyCodes(),
          MyCodes(),
          MyCodes(),
          MyCodes(),
          MyCodes(),
          MyCodes(),
        ],
      ),
    );
  }
}
