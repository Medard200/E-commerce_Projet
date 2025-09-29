import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ProgressBar extends StatelessWidget {
  int stepActuel;
  ProgressBar({
    required this.stepActuel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        return Row(
          children: [
            Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: index < stepActuel
                    ? mainColor
                    : const Color.fromARGB(255, 218, 222, 251),
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            if (index < 3) // To avoid adding a separator after the last step
              Container(
                height: 2,
                width: 50,
                color: index < stepActuel
                    ? mainColor
                    : const Color.fromARGB(255, 218, 222, 251),
              ),
          ],
        );
      }),
    );
  }
}
