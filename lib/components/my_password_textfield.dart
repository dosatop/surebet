import 'package:flutter/material.dart';

class MyPasswordTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;

  const MyPasswordTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.obscureText,
    this.suffixIcon,
  });

  @override
  State<MyPasswordTextField> createState() => _MyPasswordTextFieldState();
}

class _MyPasswordTextFieldState extends State<MyPasswordTextField> {
  bool _obscureText = true;

  bool showEyeIcon() {
    // if(widget.controller.isEmpty);
    print(widget.controller.text.isNotEmpty);
    return widget.controller.text.isNotEmpty;
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextField(
        style: TextStyle(
          color: Theme.of(
            context,
          ).colorScheme.surface,
        ),
        controller: widget.controller,
        obscureText: _obscureText,
        onChanged: (_) {
          setState(() {}); // Rebuild to update eye icon visibility
        },
        cursorColor: Colors.black,
        decoration: InputDecoration(
          // label: Text("Password"),
          hintText: widget.hintText,
          suffixIcon: showEyeIcon()
              ? IconButton(
                  onPressed: _togglePasswordVisibility,
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                )
              : null,
          hintStyle: TextStyle(
            color: Colors.black,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onTertiary,
            ),
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              12,
            ),
            borderSide: BorderSide(
              color: Theme.of(
                context,
              ).colorScheme.secondary,
            ),
          ),
          fillColor: Theme.of(context).colorScheme.primary,
          // focusColor: Theme.of(context).colorScheme.tertiary,
        ),
      ),
    );
  }
}
