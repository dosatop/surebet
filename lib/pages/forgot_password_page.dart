import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController _emailController = TextEditingController();
  bool _isSending = false;

  Future<void> sendPasswordResetEmail(String email) async {
    setState(() {
      _isSending = true;
    });
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      showSnackBar("Password reset email sent! Check your inbox.");
      _emailController.clear();
    } on FirebaseAuthException catch (e) {
      showSnackBar("Failed to send password reset email: ${e.message}");
    } finally {
      setState(() {
        _isSending = false;
      });
    }
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 3),
        content: Text(message),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forgot Password')),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 49,
          vertical: 25,
        ),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'Enter your email address to reset your password.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 20),
            _isSending
                ? CircularProgressIndicator(color: Colors.white)
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.secondary,
                    ),
                    onPressed: _isSending
                        ? null
                        : () {
                            final email = _emailController.text.trim();
                            if (email.isEmpty) {
                              showSnackBar("Please enter your email address.");
                            } else {
                              sendPasswordResetEmail(email);
                            }
                          },
                    child: Text(
                      'Send Reset Email',
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.surface,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
