import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ButtonComponents extends StatelessWidget {
  String textButton;
  Color buttonColor;
  Color buttonTextColor;

  ButtonComponents({
    super.key,
    required this.textButton,
    Color? buttonColor,
    Color? buttonTextColor,
  })  : buttonColor = buttonColor ?? mainColor,
        buttonTextColor = buttonTextColor ?? Colors.white;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: buttonColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          textButton,
          style: TextStyle(
            color: buttonTextColor,
            fontSize: 20,
            fontFamily: "BebasNeue",
          ),
        ),
      ),
    );
  }
}
