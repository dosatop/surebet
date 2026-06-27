import 'package:flutter/material.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // 1. Create animation controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8), // total loading time
    );

    // 2. Define animation from 0 to 1
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    )..addListener(() {
        setState(() {});
      });

    // 3. Start animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(
        context,
      ).colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.all(
          16.0,
        ),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 350,
              margin: const EdgeInsets.only(
                top: 100.0,
                right: 16.0,
                left: 16.0,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary,
                    offset: Offset(0, 0),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Image.asset(
                  "lib/assets/images/stadium.jpg",
                  height: double.infinity,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            // CircularProgressIndicator(),
            Center(
                child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Sure",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(
                      context,
                    ).colorScheme.primary,
                  ),
                ),
                Text(
                  "Bet",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(
                      context,
                    ).colorScheme.onPrimary,
                  ),
                )
              ],
            )),
            SizedBox(
              height: 5,
            ),
            Text(
              "Master the game, predict the win.",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Theme.of(
                  context,
                ).colorScheme.onTertiary,
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  _animation.value == 1.0
                      ? 'ANALYZED LIVE DATA'
                      : 'ANALYZING LIVE DATA',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Theme.of(
                      context,
                    ).colorScheme.onTertiary,
                  ),
                ),
                // Show percentage
                Text(
                  "${(_animation.value * 100).toInt()}%",
                  style: TextStyle(
                    color: _animation.value == 1.0
                        ? Theme.of(
                            context,
                          ).colorScheme.onPrimary
                        : Theme.of(
                            context,
                          ).colorScheme.onTertiary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            SizedBox(
              width: 300,
              child: LinearProgressIndicator(
                borderRadius: BorderRadius.circular(
                  12,
                ),
                value: _animation.value, // progress 0.0 -> 1.0
                minHeight: 10,
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.primary,
                color: _animation.value == 1.0
                    ? Theme.of(
                        context,
                      ).colorScheme.onPrimary
                    : Theme.of(
                        context,
                      ).colorScheme.onTertiary,
              ),
            ),
            const SizedBox(
              height: 20,
            ),

            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  if (_animation.value == 1.0) {
                    Navigator.popAndPushNamed(context, "/loginRegisterPage");
                  }
                },
                // style: ElevatedButton.styleFrom(
                //   backgroundColor: Theme.of(context,).elevatedButtonTheme,
                //   padding:
                //       const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(12),
                //   ),
                // ),
                child: Center(
                  child: Text(
                    "Get Started",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),

            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Center(
                  child: Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                      "Version 1.0.0 Copyright © 2023 SureBet. All rights reserved.",
                      style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
