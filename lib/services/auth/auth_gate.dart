import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:surebet/pages/home_page.dart';
import 'package:surebet/services/auth/login_register_page.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: StreamBuilder<User?>(
  stream: FirebaseAuth.instance.authStateChanges(),
  builder: (context, snapshot) {
    // print("Auth snapshot: ${snapshot.connectionState}, user: ${snapshot.data}");

    if (snapshot.connectionState == ConnectionState.waiting) {
      return Center(child: CircularProgressIndicator());
    } else if (snapshot.hasData) {
      // print("User is logged in, navigating to HomePage");
      return HomePage();
    } else {
      // print("User is NOT logged in, showing LoginRegisterPage");
      return LoginRegisterPage();
    }
  },
),

    );
  }
}
