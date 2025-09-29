import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/checkout/Controller/controller.dart';
import 'package:ecommerceprojet/app/modules/checkout3.dart/View/checkout3.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Checkout2 extends StatefulWidget {
  const Checkout2({super.key});

  @override
  State<Checkout2> createState() => _Checkout2State();
}

class _Checkout2State extends State<Checkout2> {
  List<String> paymentMethods = [
    "Carte de crédit",
    "PayPal",
    "Virement bancaire",
    "Payoneer",
    "Cryptomonnaie",
    "Apple Pay",
    "Google Pay",
    "Amazon Pay",
    "Stripe",
  ];
  String? selectedPaymentMethod;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "Caisse2",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProgressBar(stepActuel: 2),
            Space(),
            Center(
              child: Text(
                "Selectionnez votre mode de paiement",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Space(),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              height: 400,
              child: ListView.builder(
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        ListTile(
                          title: TextComponents(
                            text: paymentMethods[index],
                          ),
                          leading: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              Icons.payment,
                              color: Colors.black,
                            ),
                          ),
                          trailing: Radio<String>(
                            value: paymentMethods[index],
                            groupValue: selectedPaymentMethod,
                            onChanged: (value) {
                              setState(() {
                                selectedPaymentMethod = value;
                              });
                            },
                          ),
                        ),
                        Container(
                          height: 1,
                          color: Colors.grey[300],
                        ),
                      ],
                    );
                  },
                  itemCount: paymentMethods.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics()),
            ),
            Space(height: MediaQuery.of(context).size.height * 0.23),
            GestureDetector(
              onTap: () {
                if (selectedPaymentMethod != null) {
                  // Navigate to the next step or perform the payment action
                  Get.to(Checkout3());
                } else {
                  // Show a message to select a payment method
                  Get.snackbar(
                    "Erreur",
                    "Veuillez sélectionner un mode de paiement.",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                }
              },
              child: ButtonComponents(
                textButton: "Continuer",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
