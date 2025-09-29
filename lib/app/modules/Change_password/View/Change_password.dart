import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/form_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Successful/View/successful_Connection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();
  TextEditingController oldpasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: TextComponents(
                      text: "Changer le mot de passe",
                      fontSize: 30,
                      fontWeight: FontWeight.bold),
                ),
                Space(),
                TextComponents(text: 'Ancien mot de passe', fontSize: 15),
                Space(height: 10),
                Form_components(
                  controller: oldpasswordController,
                  textInputType: TextInputType.visiblePassword,
                  obscureText: true,
                ),
                Space(),
                TextComponents(text: 'Nouveau mot de passe', fontSize: 15),
                Space(height: 10),
                Form_components(
                  controller: passwordController,
                  textInputType: TextInputType.visiblePassword,
                  obscureText: true,
                ),
                Space(),
                TextComponents(
                    text: 'Confirmer le nouveau mot de passe', fontSize: 15),
                Space(height: 10),
                Form_components(
                  textInputType: TextInputType.visiblePassword,
                  controller: confirmController,
                  obscureText: true,
                ),
                Space(height: 30),
                GestureDetector(
                  onTap: () {
                    // Handle password change
                  },
                  child: GestureDetector(
                    onTap: () {
                      // Handle password change
                      if (passwordController.text != confirmController.text) {
                        Get.snackbar("Erreur",
                            "Les mots de passes ne sont pas identique",
                            backgroundColor: Colors.red,
                            colorText: Colors.white);
                      } else {
                        Get.snackbar("Bien",
                            "Les mots de passes est modifié avec succès",
                            backgroundColor: Colors.green,
                            colorText: Colors.white);
                        Get.to(SuccessfulConnection());
                      }
                    },
                    child: ButtonComponents(
                      textButton: "Changer le mot de passe",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
