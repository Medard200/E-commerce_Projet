import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/checkout/View/checkout.dart';
import 'package:ecommerceprojet/app/modules/panier/Controller/controller.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Parnier extends StatefulWidget {
  const Parnier({super.key});

  @override
  State<Parnier> createState() => _ParnierState();
}

class _ParnierState extends State<Parnier> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          "Panier",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Stack(
            children: [
              Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: homeBgColor),
                  child:
                      Icon(Icons.shopping_cart, color: Colors.black, size: 25)),
              Positioned(
                right: 3,
                top: 0,
                child: Container(
                  height: 18,
                  width: 18,
                  decoration: BoxDecoration(
                    color: Colors.deepOrangeAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: TextComponents(
                      text: "3",
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            ],
          ),
          Space(
            width: 10,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                CustomProductBox(
                    "Montre Rolex", "Montre de luxe pour tous", 3000),
                CustomProductBox(
                    "t-shirt Homme", "Un t-shirt confortable pour homme", 3000),
              ],
            ),
            Space(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(
                    text: "Total:", fontSize: 20, fontWeight: FontWeight.bold),
                Space(width: 10),
                TextComponents(
                    text: "6000 Fcfa",
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ],
            ),
            Space(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                // Action to perform when the button is tapped
                Get.to(Checkout());
              },
              child: ButtonComponents(textButton: "Valider la commande"),
            )
          ],
        ),
      ),
    );
  }
}
