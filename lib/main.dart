import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:surebet/firebase_options.dart';
import 'package:surebet/pages/account_page.dart';
import 'package:surebet/pages/bet_game_page.dart';
import 'package:surebet/pages/first_page.dart';
import 'package:surebet/pages/forgot_password_page.dart';
import 'package:surebet/pages/games_page.dart';
import 'package:surebet/pages/home_page.dart';
import 'package:surebet/pages/login_page.dart';
import 'package:surebet/pages/profile_information_page.dart';
import 'package:surebet/pages/settings_page.dart';
import 'package:surebet/pages/splash_screen_page.dart';
import 'package:surebet/pages/stake_page.dart';
import 'package:surebet/services/auth/auth_gate.dart';
import 'package:surebet/services/auth/auth_service.dart';
import 'package:surebet/services/auth/login_register_page.dart';
import 'package:surebet/services/auth/observer_auth.dart';
import 'package:surebet/theme/dark_theme.dart';
import 'package:surebet/theme/light_theme.dart';
import 'package:surebet/theme/theme_provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // Initialize Hive
  await Hive.initFlutter();
  // await getFcmToken();

  // Open a Hive box for caching (name it as needed)
  await Hive.openBox('cachedGames');

  AuthService().initNotifications();
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: AppLifecycleHandler(child: const MyApp()),
    ),
  );
}

// void handleMessage(RemoteMessage message) {
//   final route = message.data['route']; // You send this from FCM
//   if (route != null) {
//     navigatorKey.currentState?.pushNamed(route);
//   } else {
//     print(message.data);
//   }
// }

// void checkInitialMessage() async {
//   RemoteMessage? message = await FirebaseMessaging.instance.getInitialMessage();
//   if (message != null) {
//     handleMessage(message);
//   }
// }

// // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
// //   handleMessage(message);
// // });
// showMessage() {
//   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//     // You can show a dialog or local notification here
//     print("show ${message.data}");
//   });
// }

// String? lastPage;
// Future getLastPage() async {
//   final prefs = await SharedPreferences.getInstance();
//   lastPage = prefs.getString('last_page');
//   if (lastPage == 'login') {
//     return navigatorKey.currentState!.pushNamedAndRemoveUntil(
//       "/loginRegisterPage",
//       (route) => false,
//     );
//   } else {
//     return runApp(MyApp(initialRoute: '/homePage'));
//   }
// }

// Future<void> getFcmToken() async {
//   try {
//     String? token = await FirebaseMessaging.instance.getToken();

//     if (token != null) {
//       print("FCM Token: $token");

//       // Send token to your backend
//       // await sendTokenToServer(token);
//     } else {
//       print("Failed to get FCM token");
//     }
//   } catch (e) {
//     print("Error getting FCM token: $e");
//   }
// }

// Future<void> requestNotificationPermission() async {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;

//   NotificationSettings settings = await messaging.requestPermission(
//     alert: true,
//     announcement: false,
//     badge: true,
//     carPlay: false,
//     criticalAlert: false,
//     provisional: false,
//     sound: true,
//   );

//   if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//     debugPrint('User granted permission');
//   } else if (settings.authorizationStatus == AuthorizationStatus.denied) {
//     debugPrint('User denied permission');
//   } else {
//     debugPrint('User permission status: ${settings.authorizationStatus}');
//   }
// }

class MyApp extends StatelessWidget {
  final String? initialRoute;

  const MyApp({super.key, this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // initialRoute: "/firstPage",
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      // initialRoute: initialRoute,
      home: SplashScreenPage(),
      routes: {
        "/firstPage": (context) => FirstPage(),
        "/homePage": (context) => HomePage(),
        "/settingsPage": (context) => SettingsPage(),
        "/authGate": (context) => AuthGate(),
        "/loginPage": (context) => LoginPage(),
        "/loginRegisterPage": (context) => LoginRegisterPage(),
        "/betGamePage": (context) => BetGamePage(),
        "/accountPage": (context) => AccountPage(),
        "/gamesPage": (context) => GamesPage(),
        "/stakePage": (context) => StakePage(),
        "/forgotPasswordPage": (context) => ForgotPasswordPage(),
        "/profileInformationPage": (context) => ProfileInformationPage(),
      },
      theme: lightMode,
      darkTheme: darkMode,
    );
  }
}
