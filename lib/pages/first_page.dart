import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:surebet/services/auth/auth_service.dart';
import 'package:surebet/services/auth/login_register_page.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  @override
  void initState() {
    super.initState();

    // Schedule navigation after widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 3), () {
        Navigator.of(context).pushReplacement(
          _createFadeRoute(),
        );
      });
    });

    checkUserLogInState();
  }

  Route _createFadeRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          LoginRegisterPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration:
          const Duration(milliseconds: 1000), // adjust as needed
    );
  }

  snackBar(String message) {
    return ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        duration: Duration(
          seconds: 1,
        ),
        content: Text(
          message,
        ),
      ),
    );
  }

  void checkBiometricLogin() async {
    final prefs = await SharedPreferences.getInstance();
    bool biometricEnabled = prefs.getBool('biometric_enabled') ?? false;

    if (biometricEnabled) {
      final List authenticate = await AuthService().authenticate();

      if (authenticate[1]) {
        // await AuthService().getToken();
        final user = FirebaseAuth.instance.currentUser;
        // Navigate to home screen or unlock the session
        if (user != null) {
          snackBar("Logged in with biometrics");
          Navigator.pushReplacementNamed(
            context,
            '/homePage',
          );
        } else {
          snackBar(
            "You need to login with your credentials",
          );
        }
      } else {
        snackBar(
          "Fingerprint Canceled",
        );
      }
    } else {
      snackBar(
        "Fingerprint not enabled",
      );
    }
  }

  Future<bool> checkUserLogInState() async {
    final prefs = await SharedPreferences.getInstance();
    final bool userLogInState = prefs.getBool('is_logged_in') ?? false;
    // print("user $userLogInState");
    return userLogInState;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipOval(
              child: Image.asset(
                "lib/assets/images/surebet_original.png",
                height: 100,
                fit: BoxFit.fitHeight,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "S U R E B E T",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
