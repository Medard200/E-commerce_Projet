import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Checkout4/View/Checkout4.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../checkout/Controller/controller.dart';

class Checkout3 extends StatefulWidget {
  const Checkout3({super.key});

  @override
  State<Checkout3> createState() => _Checkout3State();
}

class _Checkout3State extends State<Checkout3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "Caisse3",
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
            ProgressBar(stepActuel: 3),
            Space(),
            TextComponents(
                text: "banque mobile",
                fontSize: 20,
                fontWeight: FontWeight.bold),
            Space(),
            Container(
              height: 300,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: loginButtonColor,
                    ),
                  );
                },
              ),
            ),
            Space(height: MediaQuery.of(context).size.height * 0.36),
            GestureDetector(
              onTap: () {
                // Action à effectuer lors du tap
                Get.to(Checkout4());
              },
              child: ButtonComponents(textButton: "Suivant"),
            )
          ],
        ),
      ),
    );
  }
}
