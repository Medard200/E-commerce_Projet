import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Connexion/View/login.dart';
import 'package:ecommerceprojet/app/modules/home_product.dart/View/home_Product.dart';
import 'package:ecommerceprojet/app/modules/inscription/View/sing_up.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: homeBgColor,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: homeBgColor,
        child: Column(
          children: [
            TextComponents(
                text: "Bienvenue", fontSize: 30, fontWeight: FontWeight.bold),
            TextComponents(
                text: "Commencez à faire du shopping en ligne", fontSize: 15),
            Space(
              height: 40,
            ),
            Image.asset("assets/images/homeImage.png"),
            Space(
              height: 40,
            ),
            GestureDetector(
              onTap: () {
                // Action to perform when the button is tapped
                Get.to(SingUp());
              },
              child: ButtonComponents(
                textButton: "S'inscrire",
              ),
            ),
            Space(),
            GestureDetector(
              onTap: () {
                // Action to perform when the button is tapped
                Get.to(Login());
              },
              child: ButtonComponents(
                textButton: "Se connecter",
                buttonColor: loginButtonColor,
                buttonTextColor: Colors.black,
              ),
            ),
            Space(),
            GestureDetector(
              onTap: () {
                Get.offAll(HomeProduct());
              },
              child: TextComponents(
                  text: "Non Merci", fontSize: 15, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
