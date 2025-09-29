import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/form_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Connexion/View/login.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingUp extends StatefulWidget {
  SingUp({super.key});

  @override
  State<SingUp> createState() => _SingUpState();
}

class _SingUpState extends State<SingUp> {
  TextEditingController nameController = TextEditingController();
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
                    text: "S'inscrire",
                    fontSize: 30,
                    fontWeight: FontWeight.bold),
              ),
              Space(
                height: 30,
              ),
              TextComponents(text: "Nom", fontSize: 15),
              Space(
                height: 10,
              ),
              Form_components(
                textInputType: TextInputType.name,
                controller: nameController,
              ),
              Space(
                height: 20,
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
                height: 30,
              ),
              ButtonComponents(
                textButton: "S'inscrire",
                buttonColor: mainColor,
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
                        text: "Vous avez déjà un compte ?",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: " Se connecter",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: mainColor,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Action to perform when the text is tapped
                            // For example, navigate to the registration page
                            Get.to(Login());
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
