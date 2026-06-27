import 'package:flutter/material.dart';

class MyButtontile extends StatelessWidget {
  final String imagePath;
  final Color? color;
  final String tileText;
  final Function()? onTap;

  const MyButtontile({
    super.key,
    required this.imagePath,
    required this.onTap,
    this.color,
    required this.tileText,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).colorScheme.onSurface,
          ),
          borderRadius: BorderRadius.circular(
            12,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(
              imagePath,
              height: 15,
              // width: 40,
              color: color,
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              tileText,
              style: TextStyle(
                fontSize: 16,
                // fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
