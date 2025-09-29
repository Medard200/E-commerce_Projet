import 'package:flutter/material.dart';

// ignore: must_be_immutable
class TextComponents extends StatelessWidget {
  Color color;
  double fontSize;
  FontWeight fontWeight;
  TextAlign textAlign;
  String text;
  String textFamily;

  TextComponents({
    super.key,
    this.color = Colors.black,
    this.fontSize = 18.0,
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.left,
    this.textFamily = "Lato",
    required this.text,
  });
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: textFamily,
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
    );
  }
}
