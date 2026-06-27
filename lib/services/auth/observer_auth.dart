import 'package:flutter/material.dart';
import 'package:surebet/main.dart';

class AppLifecycleHandler extends StatefulWidget {
  final Widget child;

  const AppLifecycleHandler({super.key, required this.child});

  @override
  State<AppLifecycleHandler> createState() => _AppLifecycleHandlerState();
}

class _AppLifecycleHandlerState extends State<AppLifecycleHandler>
    with WidgetsBindingObserver {
  bool _shouldLock = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.paused) {
      _shouldLock = true;
    } else if (state == AppLifecycleState.resumed && _shouldLock) {
      _shouldLock = false;

      // final prefs = await SharedPreferences.getInstance();
      // final isBiometricEnabled = prefs.getBool('biometric_enabled') ?? false;

// if (isBiometricEnabled) {
      // ✅ Post-frame callback ensures navigation context is available
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return; // ✅ prevent navigation on unmounted widget
        navigatorKey.currentState
            ?.pushNamedAndRemoveUntil('/loginRegisterPage', (_) => false);
      });

      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
