import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/form_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Change_password/View/Change_password.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: TextComponents(
                      text: "Mot de passe oublié",
                      fontSize: 30,
                      fontWeight: FontWeight.bold),
                ),
                TextComponents(
                    text:
                        "Entrez votre adresse e-mail pour réinitialiser votre mot de passe",
                    fontSize: 15,
                    textAlign: TextAlign.center),
                Space(),
                Image.asset(
                  "assets/images/passwordforgot.png",
                  scale: 1,
                ),
                Space(),
                TextComponents(text: "Adresse E-mail", fontSize: 15),
                Space(
                  height: 10,
                ),
                Form_components(
                  controller: emailController,
                  textInputType: TextInputType.emailAddress,
                ),
                Space(
                  height: 20,
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(ChangePassword());
                  },
                  child: ButtonComponents(
                    textButton: "Réinitialiser le mot de passe",
                  ),
                ),
                Space(
                  height: 20,
                ),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Revenir à la ",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text: "Connexion",
                          style: TextStyle(
                              fontSize: 15,
                              color: mainColor,
                              fontWeight: FontWeight.bold),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.back();
                            },
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )),
    );
  }
}
