import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/home_product.dart/View/home_Product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  TextComponents(
                      text: "Commençons a faire du shopping",
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      textAlign: TextAlign.center),
                  Space(
                    height: 10,
                  ),
                  TextComponents(
                    text: "Bienvenue sur notre boutique en ligne !",
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                    textAlign: TextAlign.center,
                  )
                ],
              ),
              Material(
                borderRadius: BorderRadius.circular(10),
                elevation: 3,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.35,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage("assets/images/welcome.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Navigate to the next screen
                  Get.to(HomeProduct());
                },
                child: ButtonComponents(textButton: "Commencer"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
