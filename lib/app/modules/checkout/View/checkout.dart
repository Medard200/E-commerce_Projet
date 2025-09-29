import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/form_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Checkout2/view/checkout2.dart';
import 'package:ecommerceprojet/app/modules/checkout/Controller/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Checkout extends StatefulWidget {
  const Checkout({super.key});

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  TextEditingController nameController = TextEditingController();
  TextEditingController postalController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  List<String> shippingAddress = ["Lome", "Cotonou", "Bénin", "Abidjan"];
  String? selectedAddress;
  List<String> districts = ["A", "B", "C", "D"];
  String? selectedDistrict;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "Caisse",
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
            ProgressBar(stepActuel: 1),
            Space(),
            Center(
              child: TextComponents(
                  text: "Addresse du shipping",
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            Space(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextComponents(text: "Nom", fontSize: 16),
                Space(
                  height: 5,
                ),
                Form_components(
                  textInputType: TextInputType.name,
                  controller: nameController,
                ),
                Space(),
                TextComponents(text: "Ville", fontSize: 16),
                Space(
                  height: 5,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: DropdownButton(
                    underline: SizedBox(),
                    isExpanded: true,
                    hint: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextComponents(text: "Sélectionner une ville"),
                    ),
                    items: shippingAddress.map((address) {
                      return DropdownMenuItem(
                        value: address,
                        child: TextComponents(text: address),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedAddress = value;
                      });
                    },
                    value: selectedAddress,
                  ),
                ),
                Space(),
                TextComponents(text: "Code postal", fontSize: 16),
                Space(
                  height: 5,
                ),
                Form_components(
                  textInputType: TextInputType.number,
                  controller: postalController,
                ),
                Space(),
                TextComponents(text: "district", fontSize: 16),
                Space(
                  height: 5,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: DropdownButton(
                    underline: SizedBox(),
                    isExpanded: true,
                    hint: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextComponents(text: "Sélectionner un district"),
                    ),
                    items: districts.map((district) {
                      return DropdownMenuItem(
                        value: district,
                        child: TextComponents(text: district),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedDistrict = value;
                      });
                    },
                    value: selectedDistrict,
                  ),
                ),
                Space(),
                TextComponents(text: "Numéro de téléphone", fontSize: 16),
                Space(
                  height: 5,
                ),
                Form_components(
                  textInputType: TextInputType.number,
                  controller: phoneController,
                ),
                Space(height: MediaQuery.of(context).size.height * 0.12),
                GestureDetector(
                  onTap: () {
                    // Handle button tap
                    Get.to(Checkout2());
                  },
                  child: ButtonComponents(textButton: "Suivant"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
