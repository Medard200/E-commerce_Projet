import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/home_product.dart/View/home_Product.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: TextComponents(
          text: "Notification",
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Color.fromARGB(255, 218, 222, 251),
                radius: 80,
                child: Icon(
                  Icons.notifications_off_outlined,
                  size: 80,
                  color: mainColor,
                ),
              ),
              Space(),
              TextComponents(
                text: "PAS DE NOTIFICATION",
                fontWeight: FontWeight.bold,
              ),
              Space(
                height: 5,
              ),
              TextComponents(
                text:
                    "Rien à signaler… pour l’instant. On vous alerte dès qu’il y a du nouveau !",
                color: const Color.fromARGB(255, 145, 145, 145),
                textAlign: TextAlign.center,
              ),
              Space(height: 50),
              GestureDetector(
                onTap: () {
                  // Action à effectuer lors du tap
                  Get.offAll(HomeProduct());
                },
                child: ButtonComponents(
                  textButton: "Retour à l'accueil",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
