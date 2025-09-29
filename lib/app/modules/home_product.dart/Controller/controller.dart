import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Categories/View/categorie_detail.dart';
import 'package:ecommerceprojet/app/modules/Detail/view/detail.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

bool isMan = true;
bool isWoman = false;
bool isChild = false;

CategoryBox(String productType, BuildContext context, String categoriypath) {
  return GestureDetector(
    onTap: () {
      Get.to(CategorieDetail(productName: productType));
    },
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(categoriypath), fit: BoxFit.contain),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: mainColor, width: 2),
            ),
          ),
          Space(height: 10),
          TextComponents(
              text: productType,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black),
        ],
      ),
    ),
  );
}

ProduitsBox(BuildContext context, String ProductName, ProductReview,
    ProductPrice, ProductPricePromo, path) {
  return GestureDetector(
    onTap: () {
      Get.to(Detail(
        path: path,
      ));
    },
    child: Card(
      child: Container(
        height: 350,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            )),
        child: Column(
          children: [
            Container(
              height: 190,
              decoration: BoxDecoration(
                image:
                    DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
                color: greyColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
            ),
            Space(height: 10),
            TextComponents(
              text: ProductName,
              fontWeight: FontWeight.bold,
            ),
            Space(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Row(
                    children: [
                      Icon(Icons.star,
                          color: Colors.deepOrangeAccent, size: 15),
                      Icon(Icons.star,
                          color: Colors.deepOrangeAccent, size: 15),
                      Icon(Icons.star,
                          color: Colors.deepOrangeAccent, size: 15),
                      Icon(Icons.star,
                          color: Colors.deepOrangeAccent, size: 15),
                      Icon(Icons.star, color: Colors.amber, size: 15),
                    ],
                  ),
                  Space(width: 5),
                  TextComponents(
                      text: ProductReview,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black),
                ],
              ),
            ),
            Space(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    TextComponents(
                      text: ProductPricePromo,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black,
                    ),
                    TextComponents(
                      text: "Fcfa",
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black,
                    ),
                  ],
                ),
                Space(
                  width: 5,
                ),
                Row(
                  children: [
                    Text(
                      ProductPrice,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    Text(
                      "Fcfa",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Space(
              height: 5,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: GestureDetector(
                onTap: () {},
                child: Container(
                    height: 40,
                    child: ButtonComponents(textButton: "Ajouter au panier")),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

List<String> productName = [
  "T-shirts",
  "Pantalon",
  "Chaussures",
  "Jeans",
  "Robes",
  "Vestes",
  "Ceintures",
];

List<String> productImages = [
  "assets/images/tshirt.jpg",
  "assets/images/pantalon.jpg",
  "assets/images/chaussure.jpg",
  "assets/images/jeans.jpg",
  "assets/images/robe.jpg",
  "assets/images/veste.jpg",
  "assets/images/accessoire.jpg",
];
