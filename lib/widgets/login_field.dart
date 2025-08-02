import 'package:flutter/material.dart';
import 'package:responsive_login_ui/pallete.dart';

class LoginField extends StatelessWidget {
  final String hintText;
  final Widget iconName;
  // final bool showValue;
  const LoginField({super.key, required this.hintText, required this.iconName});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: TextFormField(
        // obscureText: showValue,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(23),
          hintText: hintText,
          prefixIcon: iconName,
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Pallete.borderColor, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Pallete.gradient2, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
