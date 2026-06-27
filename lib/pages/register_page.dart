import 'package:flutter/material.dart';
import 'package:surebet/components/my_button.dart';
import 'package:surebet/components/my_buttontile.dart';
import 'package:surebet/components/my_password_textfield.dart';
import 'package:surebet/components/my_textfield.dart';
import 'package:surebet/services/api/surebet_api.dart';
import 'package:surebet/services/auth/auth_gate.dart';
import 'package:surebet/services/auth/auth_service.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  final Function(File pickedImage) onImagePicked;

  const RegisterPage({
    super.key,
    this.onTap,
    required this.onImagePicked,
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isLoading = false;
  File? _pickedImage;
  // ignore: unused_field
  final String _photoUrl = " ";

  void signUp() async {
    try {
      if (!mounted) return; // exit early if widget disposed

      setState(() {
        _isLoading = true;
      });
      if (_passwordController.text != _confirmPasswordController.text) {
        if (!mounted) return; // exit early if widget disposed

        setState(() {
          _isLoading = false;
        });
        showErrorMessage("Passwords do not match");
      } else if (_passwordController.text.isEmpty ||
          _emailController.text.isEmpty ||
          _pickedImage == null ||
          (await _pickedImage!.length()) == 0) {
        if (!mounted) return; // exit early if widget disposed

        setState(() {
          _isLoading = false;
        });
        showErrorMessage(
            "All inputs and image needs to be filled and selected");
      } else {
        await upload(_pickedImage!);
        await AuthService().signUpWithEmailPassword(
          _emailController.text,
          _passwordController.text,
          _usernameController.text,
          await upload(_pickedImage!),
        );

        if (!mounted) return; // exit early if widget disposed

        setState(() {
          _isLoading = false;
        });
        _emailController.clear();
        _passwordController.clear();
        _confirmPasswordController.clear();
        _usernameController.clear();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          SnackBar(
            duration: Duration(
              seconds: 3,
            ),
            content: Text(
              "Registration successsful",
            ),
          ),
        );
      }
    } catch (error) {
      if (!mounted) return; // exit early if widget disposed

      setState(() {
        _isLoading = false;
      });
      showErrorMessage(error);
    }
  }

  void onGoogleSignInPressed() async {
    try {
      setState(() {
        _isLoading = true;
      });
      final userCredential = await AuthService().signInWithGoogle();
      if (userCredential.toString().isNotEmpty) {
        setState(() {
          _isLoading = false;
        });
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (BuildContext context) {
          return AuthGate();
        }));
      } else {
        setState(() {
          _isLoading = false;
        });
        showErrorMessage("Google sign-in failed");
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      showErrorMessage("Error: $e");
    }
  }

  void showErrorMessage(error) {
    _emailController.clear();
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

  // void showErrorMessage(error) {
  //   _passwordController.clear();
  //   _confirmPasswordController.clear();
  //   showDialog(
  //       context: context,
  //       builder: (context) {
  //         return AlertDialog(
  //           title: Center(
  //             child: Text(
  //               error.toString(),
  //               textAlign: TextAlign.center,
  //               style: TextStyle(
  //                 color: Colors.red,
  //                 fontSize: 16,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ),
  //           backgroundColor: Theme.of(context).colorScheme.surface,
  //         );
  //       });
  // }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (pickedFile != null) {
      final imageFile = File(pickedFile.path);

      setState(() {
        _pickedImage = imageFile;
      });

      widget.onImagePicked(imageFile); // callback to parent/AuthService
      // upload(_pickedImage!);

      // return imageFile;
    } else {
      // User canceled image picking
      // return null;
    }
  }

  Future<String> upload(File image) async {
    final String link = await SurebetApi.uploadPhoto(image);

    if (link.isNotEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(
          duration: Duration(
            seconds: 1,
          ),
          content: Text(
            "Image uploaded successfully",
          ),
        ),
      );
      // setState(() {
      //   _photoUrl = link;
      // });
      return link;
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(
          duration: Duration(
            seconds: 1,
          ),
          content: Text(
            "Image uploading error",
          ),
        ),
      );
      return "Error";
    }
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 30),

              // App logo
              Container(
                width: 100, // Set width and height to make it circular
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(),
                ),
                child: ClipOval(
                  child: Image.asset(
                    "lib/assets/images/surebet_original.png",
                    fit: BoxFit.contain,
                    // color: Colors.blue, // optional tint
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Welcome text
              Text(
                "You are welcome!!.. Few steps to join us",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),

              const SizedBox(height: 30),

              // Email field
              MyTextField(
                // labelText: "Email",
                hintText: "Enter your email",
                controller: _emailController,
                obscureText: false,
              ),

              const SizedBox(height: 10),

              // Password
              MyPasswordTextField(
                hintText: "Create a password",
                controller: _passwordController,
                obscureText: true,
              ),

              const SizedBox(height: 10),

              // Confirm password
              MyPasswordTextField(
                hintText: "Confirm your password",
                controller: _confirmPasswordController,
                obscureText: true,
              ),

              const SizedBox(height: 10),
              // Username
              MyTextField(
                // labelText: "Username",
                hintText: "Choose a username",
                controller: _usernameController,
                obscureText: false,
              ),

              const SizedBox(height: 20),
              // Image picker
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                      radius: 30,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.secondary,
                      backgroundImage: _pickedImage != null
                          ? FileImage(_pickedImage!)
                          : null,
                      child: _pickedImage == null
                          ? Icon(
                              Icons.person,
                              size: 30,
                              color: Theme.of(
                                context,
                              ).colorScheme.surface,
                            )
                          : null),
                  const SizedBox(width: 16),
                  TextButton.icon(
                    onPressed: _pickImage,
                    style: TextButton.styleFrom(
                      side: BorderSide(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary,
                      ),
                    ),
                    icon: Icon(
                      Icons.image,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    label: Text(
                      "Choose Image",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Register button
              _isLoading
                  ? CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.tertiary,
                    )
                  : MyButton(text: "Register", onTap: signUp),

              const SizedBox(height: 40),

              // Social login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyButtontile(
                    imagePath: "lib/assets/images/google.png",
                    tileText: "Google",
                    onTap: onGoogleSignInPressed,
                  ),
                  const SizedBox(width: 20),
                  MyButtontile(
                    imagePath: "lib/assets/images/apple.png",
                    tileText: "Apple",
                    onTap: () {},
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Toggle to login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Are you a member?",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  GestureDetector(
                    onTap: widget.onTap,
                    child: Text(
                      "Login now",
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
