import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Successful/View/successful_Payement.dart';
import 'package:ecommerceprojet/app/modules/checkout/Controller/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Checkout4 extends StatefulWidget {
  const Checkout4({super.key});

  @override
  State<Checkout4> createState() => _Checkout4State();
}

class _Checkout4State extends State<Checkout4> {
  TextEditingController cartNumberComtroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "Confirmation",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            ProgressBar(stepActuel: 4),
            Space(),
            TextComponents(
                text: "Paiement", fontSize: 20, fontWeight: FontWeight.bold),
            Space(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(
                    text: "Montant principal", fontWeight: FontWeight.bold),
                TextComponents(
                    text: "100.000 Fcfa",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ],
            ),
            Space(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(
                    text: "Frais de traitement", fontWeight: FontWeight.bold),
                TextComponents(
                    text: "2000 Fcfa",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ],
            ),
            Space(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(
                    text: "Montant total", fontWeight: FontWeight.bold),
                TextComponents(
                    text: "102.000 Fcfa",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ],
            ),
            Space(),
            Divider(),
            Space(),
            TextComponents(
                text: "Entrez votre numéro de compte",
                fontWeight: FontWeight.bold),
            Space(),
            TextField(
              controller: cartNumberComtroller,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: "212-3456-789",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            Space(height: MediaQuery.of(context).size.height * 0.39),
            GestureDetector(
                onTap: () {
                  Get.to(SuccessfulPayement());
                },
                child: ButtonComponents(textButton: "Confirmer le paiement")),
          ],
        ),
      ),
    );
  }
}
