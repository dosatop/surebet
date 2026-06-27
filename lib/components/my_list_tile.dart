import 'package:flutter/material.dart';

class MyListTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Function()? onTap;

  const MyListTile({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 70.0,
      ),
      child: ListTile(
        // contentPadding: EdgeInsets.only(
        //   left: 40,
        // ),
        title: Text(
          label,
          style: TextStyle(
            color: Theme.of(
              context,
            ).colorScheme.onSurface,
          ),
        ),
        leading: Icon(
          icon,
          color: Theme.of(
            context,
          ).colorScheme.primary,
        ),
        onTap: onTap,
      ),
    );
  }
}
