import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:surebet/services/auth/auth_service.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isBiometricEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadBiometricSetting();
  }

  void _loadBiometricSetting() async {
    final enabled = await isBiometricEnabledForUser();
    if (!mounted) return;
    setState(() {
      _isBiometricEnabled = enabled;
    });
  }

  Future<bool> isBiometricEnabledForUser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;
    // print(user);
    final prefs = await SharedPreferences.getInstance();
    final userDataJson = prefs.getString(user.uid);
    if (userDataJson == null) return false;

    final userData = jsonDecode(userDataJson);
    // toggleBiometric(
    //   userData["biometric_enabled"] ?? false,
    // );
    return userData["biometric_enabled"] ?? false;
  }

  // void _loadBiometricSetting() async {
  //   final enabled = await isBiometricEnabledForUser();
  //   if (!mounted) return;
  //   setState(() {
  //     _isBiometricEnabled = enabled;
  //   });
  // }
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

  void toggleBiometric(bool value) async {
    print("Value $value");
    // await isBiometricEnabledForUser();
    if (value) {
      final auth = await AuthService().authenticate();

      if (auth[1]) {
        print("auth $auth");
        // Authentication succeeded, enable biometrics
        final returnMessage = await AuthService().setBiometricsEnabled(true);
        snackBar(returnMessage);
        if (!mounted) return;
        setState(() => _isBiometricEnabled = true);
      } else {
        // Authentication failed or canceled — don't enable biometrics
        if (!mounted) return;
        setState(() => _isBiometricEnabled = false);
        value = false;
        // Optionally show a message here to user
        snackBar("Biometric authentication canceled of failed");
      }
    } else {
      // Disabling biometrics directly
      final returnMessage = await AuthService().setBiometricsEnabled(false);
      snackBar(returnMessage);
      if (!mounted) return;
      setState(() => _isBiometricEnabled = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Settings",
        ),
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: Text('Enable Fingerprint Login'),
            value: _isBiometricEnabled,
            onChanged: toggleBiometric,
          )
        ],
      ),
    );
  }
}
