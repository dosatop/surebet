import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:surebet/components/my_button.dart';
import 'package:surebet/components/my_buttontile.dart';
import 'package:surebet/components/my_password_textfield.dart';
import 'package:surebet/components/my_textfield.dart';
import 'package:surebet/services/auth/auth_gate.dart';
import 'package:surebet/services/auth/auth_service.dart';

class LoginPage extends StatefulWidget {
  final Function()? onTap;

  const LoginPage({
    super.key,
    // this.isLoading,
    this.onTap,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  DateTime? lastBackPressTime;
  // bool canPop = true;
  bool isLoading = false;
  bool _isProcessing = false;

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  void signIn() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      showErrorMessage(
        "You need to fill in your email and password to login",
      );
    } else {
      try {
        if (!mounted) return;

        setState(() {
          isLoading = true;
        });
        final user = await AuthService().signInWithEmailPassword(
          _emailController.text,
          _passwordController.text,
        );
        if (!mounted) return;
        // print(user);
        if (user.toString().isNotEmpty) {
          if (!mounted) return;

          setState(() {
            isLoading = false;
          });
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (BuildContext context) {
            return AuthGate();
          }));
        }
      } catch (error) {
        if (!mounted) return;

        setState(() {
          isLoading = false;
        });
        showErrorMessage(error);
      }
    }
  }

  void onGoogleSignInPressed() async {
    try {
      if (!mounted) return;

      setState(() {
        isLoading = true;
      });
      final userCredential = await AuthService().signInWithGoogle();
      if (userCredential.toString().isNotEmpty) {
        if (!mounted) return;

        setState(() {
          isLoading = false;
        });
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (BuildContext context) {
          return AuthGate();
        }));
      } else {
        if (!mounted) return;

        setState(() {
          isLoading = false;
        });
        showErrorMessage("Google sign-in failed");
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
      showErrorMessage("Error: $e");
    }
  }

  void showErrorMessage(error) {
    if (!mounted) return;
    _passwordController.clear();
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Center(
              child: Text(
                error.toString(),
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            backgroundColor: Theme.of(context).colorScheme.surface,
          );
        });
  }

  void snackBar(String message) {
    ScaffoldMessenger.of(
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
    if (_isProcessing) return; // Already running, ignore this tap

    setState(() {
      _isProcessing = true;
      isLoading = true;
    });

    try {
      final isEnabled = await AuthService().isBiometricEnabledForUser();

      if (!isEnabled) {
        _finishBiometricFlow(error: "Fingerprint not enabled");
        return;
      }

      final List authResult = await AuthService().authenticate();

      if (!authResult[1]) {
        _finishBiometricFlow(error: "Fingerprint operation canceled by user");
        return;
      }

      final currentUser = AuthService().getCurrentUser();
      final token = await AuthService().getToken();

      if (currentUser == null || token == null) {
        _finishBiometricFlow(error: "You need to login with your credentials");
        return;
      }

      // All checks passed
      _finishBiometricFlow(successMessage: "Logged in with biometrics");

      Navigator.pushReplacementNamed(context, '/homePage');
    } catch (e) {
      _finishBiometricFlow();
      showErrorMessage(e);
    }
  }

  void _finishBiometricFlow({String? error, String? successMessage}) {
    if (!mounted) return;

    setState(() {
      _isProcessing = false;
      isLoading = false;
    });

    if (error != null) {
      snackBar(error);
    } else if (successMessage != null) {
      snackBar(successMessage);
    }
  }

  // @override
  // void dispose() {
  //   SharedPreferences.getInstance().then((prefs) {
  //     prefs.setString('last_page', 'login');
  //   });
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        automaticallyImplyLeading: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                height: 50,
              ),

              Container(
                width: 100,
                height: 80,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.secondary, // light red background
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person_pin_circle,
                  color: Theme.of(
                    context,
                  ).colorScheme.surface,
                  size: 50,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              Text(
                "Welcome Back",
                style: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40.0,
                  vertical: 8,
                ),
                child: Text(
                  "Login to find your perfect professional match",
                  style: GoogleFonts.poppins(
                    color: Theme.of(
                      context,
                    ).colorScheme.onTertiary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              MyTextField(
                hintText: "Enter your email",
                // labelText: "Email",
                controller: _emailController,
                obscureText: false,
              ),
              const SizedBox(
                height: 10,
              ),
              MyPasswordTextField(
                hintText: "Enter your password",
                controller: _passwordController,
                obscureText: true,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25.0,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () => {
                        Navigator.pushNamed(
                          context,
                          "/forgotPasswordPage",
                        ),
                      },
                      child: Text(
                        "Forgot password?",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Theme.of(
                            context,
                          ).colorScheme.onPrimary,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              isLoading ?? false
                  ? CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.secondary,
                    )
                  : MyButton(text: "Login", onTap: signIn),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Theme.of(
                            context,
                          ).colorScheme.secondary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 50,
              ),

              Center(
                child: IconButton(
                  icon: Icon(
                    Icons.fingerprint,
                    size: 50,
                  ),
                  onPressed: checkBiometricLogin,
                ),
              ),

              const SizedBox(
                height: 50,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyButtontile(
                    imagePath: "lib/assets/images/google.png",
                    tileText: "Google",
                    onTap: onGoogleSignInPressed,
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  MyButtontile(
                    imagePath: "lib/assets/images/apple.png",
                    tileText: "Apple",
                    onTap: () {},
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface,
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              // register now
            ],
          ),
        ),
      ),
    );
  }
}
