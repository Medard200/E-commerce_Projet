import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/form_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:flutter/material.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: TextComponents(
          text: "Modifier le Profil",
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 70,
              ),
              Space(
                height: 5,
              ),
              TextComponents(
                text: "Medard Koud",
                fontWeight: FontWeight.bold,
              ),
              Space(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextComponents(text: "Nom", fontSize: 15),
                  Space(
                    height: 10,
                  ),
                  Form_components(
                    controller: nameController,
                    textInputType: TextInputType.name,
                  ),
                  Space(
                    height: 20,
                  ),
                  TextComponents(text: "Mot de Passe", fontSize: 15),
                  Space(
                    height: 10,
                  ),
                  Form_components(
                    controller: passwordController,
                    textInputType: TextInputType.visiblePassword,
                    obscureText: true,
                  ),
                  Space(
                    height: 40,
                  ),
                  ButtonComponents(textButton: "Enregistrer")
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
