import 'package:flutter/material.dart';

class MyElevatedButton extends StatelessWidget {
  final String name;
  final IconData? icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final Function()? onTap;

  const MyElevatedButton({
    super.key,
    this.icon,
    this.onTap,
    required this.name,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        fixedSize: WidgetStateProperty.all(
          Size(
            100,
            50,
          ),
        ),
        backgroundColor: WidgetStateProperty.all(
          backgroundColor,
        ),
        foregroundColor: WidgetStateProperty.all(
          foregroundColor,
        ),
      ),
      onPressed: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon),
          if (icon != null) const SizedBox(width: 8),
          Text(
            name,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
