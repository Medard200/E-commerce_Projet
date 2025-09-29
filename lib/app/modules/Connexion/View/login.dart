import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/form_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/forgot_Password/View/forgot_Password.dart';
import 'package:ecommerceprojet/app/modules/inscription/View/sing_up.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:get/get.dart';

class Login extends StatefulWidget {
  Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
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
                    text: "Se connecter",
                    fontSize: 30,
                    fontWeight: FontWeight.bold),
              ),
              Space(
                height: 30,
              ),
              TextComponents(text: "Adresse E-mail", fontSize: 15),
              Space(
                height: 10,
              ),
              Form_components(
                textInputType: TextInputType.emailAddress,
                controller: emailController,
              ),
              Space(
                height: 20,
              ),
              TextComponents(text: "Mot de passe", fontSize: 15),
              Space(
                height: 10,
              ),
              Form_components(
                obscureText: true,
                textInputType: TextInputType.visiblePassword,
                controller: passwordController,
              ),
              Space(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: false,
                        onChanged: (value) {
                          // Handle checkbox state change
                        },
                      ),
                      TextComponents(text: "Se souvenir de moi", fontSize: 15),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => ForgotPassword());
                    },
                    child: TextComponents(
                      text: "Mot de passe oublié ?",
                      fontSize: 15,
                      color: mainColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Space(
                height: 30,
              ),
              GestureDetector(
                onTap: () {
                  print(emailController);
                  print(passwordController);
                },
                child: ButtonComponents(
                  textButton: "Se connecter",
                  buttonColor: mainColor,
                ),
              ),
              Space(
                height: 50,
              ),
              // Ajouter Ou au milieu des deux traits
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Colors.grey,
                      thickness: 1,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child:
                        TextComponents(text: "Ou continuer avec", fontSize: 15),
                  ),
                  Expanded(
                    child: Divider(
                      color: Colors.grey,
                      thickness: 1,
                    ),
                  ),
                ],
              ),
              Space(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/facebook_icone.png",
                            color: const Color.fromARGB(255, 0, 140, 255),
                            height: 50,
                          ),
                          TextComponents(
                            text: "Facebook",
                            fontSize: 15,
                            textFamily: "BebasNeue",
                          ),
                        ],
                      ),
                    ),
                  ),
                  Space(),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/google.png",
                            height: 30,
                          ),
                          TextComponents(
                            text: "Google",
                            fontSize: 15,
                            textFamily: "BebasNeue",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Space(
                height: 30,
              ),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Vous n'avez pas de compte ?",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: " S'inscrire",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: mainColor,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Action to perform when the text is tapped
                            // For example, navigate to the registration page
                            Get.to(SingUp());
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
