import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Account/view/edit_profile.dart';
import 'package:ecommerceprojet/app/modules/Account/view/notifications.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: TextComponents(
          text: "Compte",
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListView(
          children: [
            GestureDetector(
              onTap: () {
                Get.to(EditProfile());
              },
              child: Container(
                decoration: BoxDecoration(
                    color: greyColor2, borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  title: TextComponents(
                    text: "Modifier le profil",
                  ),
                  leading: Icon(Icons.person),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.to(Notifications());
              },
              child: ListTile(
                title: TextComponents(
                  text: "Notification",
                ),
                leading: Icon(Icons.notifications),
              ),
            ),
            ListTile(
              title: TextComponents(
                text: "Sources de suivi de commande",
              ),
              leading: Icon(Icons.local_shipping),
            ),
            ListTile(
              title: TextComponents(
                text: "Langue",
              ),
              leading: Icon(Icons.language),
            ),
            ListTile(
              title: TextComponents(
                text: "Paramètre",
              ),
              leading: Icon(Icons.settings),
            ),
            ListTile(
              title: TextComponents(
                text: "Aide",
              ),
              leading: Icon(Icons.help_outline),
            ),
            ListTile(
              title: TextComponents(
                text: "Politique de confidentialité",
              ),
              leading: Icon(Icons.privacy_tip),
            ),
            ListTile(
              title: TextComponents(
                text: "Déconnexion",
              ),
              leading: Icon(Icons.logout),
            )
          ],
        ),
      ),
    );
  }
}
