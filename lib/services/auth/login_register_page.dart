import 'dart:io';

import 'package:flutter/material.dart';
import 'package:surebet/pages/login_page.dart';
import 'package:surebet/pages/register_page.dart';

class LoginRegisterPage extends StatefulWidget {
  const LoginRegisterPage({super.key});

  @override
  State<LoginRegisterPage> createState() => _LoginRegisterPageState();
}

class _LoginRegisterPageState extends State<LoginRegisterPage> {
  bool _togglePage = false;
  // ignore: unused_field
  File? _pickedImage;

  void togglePage() {
    print('toggled');
    setState(() {
      _togglePage = !_togglePage;
    });
    // print("object");
  }

  void _handleImagePicked(File image) {
    setState(() {
      _pickedImage = image;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_togglePage) {
      print(togglePage);
      return RegisterPage(
        onImagePicked: _handleImagePicked,
        onTap: togglePage,
      );
    } else {
      return LoginPage(
        onTap: togglePage,
      );
    }
  }
}
