import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Form_components extends StatelessWidget {
  Form_components(
      {super.key,
      this.textInputType = TextInputType.emailAddress,
      this.obscureText = false,
      this.controller});

  TextInputType textInputType;
  bool obscureText;
  TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: textInputType,
      obscureText: obscureText,
      controller: controller,
      decoration: InputDecoration(
          suffixIcon: obscureText ? Icon(Icons.remove_red_eye) : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          )),
    );
  }
}
