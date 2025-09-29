import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/Account/view/account.dart';
import 'package:ecommerceprojet/app/modules/filtre/View/filtre.dart';
import 'package:ecommerceprojet/app/modules/home_product.dart/Controller/controller.dart';
import 'package:ecommerceprojet/app/modules/panier/View/parnier.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeProduct extends StatefulWidget {
  const HomeProduct({super.key});

  @override
  State<HomeProduct> createState() => _HomeProductState();
}

class _HomeProductState extends State<HomeProduct> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,

        // diminuer la hauteur de la barre d'application
        toolbarHeight: 40,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 50,
                  width: MediaQuery.of(context).size.width / 1.6,
                  decoration: BoxDecoration(
                    color: greyColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: TextFormField(
                      controller: searchController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                        focusedBorder: InputBorder.none,
                        suffixIcon: Icon(
                          Icons.search,
                          color: Colors.black,
                        ),
                        hintText: "Rechercher un produit",
                      ),
                    ),
                  ),
                ),
                Space(),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: greyColor,
                  child: IconButton(
                    icon: Icon(
                      Icons.shopping_cart,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      // Handle cart action
                      Get.to(Parnier());
                    },
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: greyColor,
                  child: IconButton(
                    icon: Icon(
                      Icons.person,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      // Handle cart action
                      Get.to(Account());
                    },
                  ),
                )
              ],
            ),
            Space(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          isMan = true;
                          isWoman = false;
                          isChild = false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        height: 40,
                        decoration: BoxDecoration(
                          color: isMan ? mainColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isMan ? Colors.transparent : mainColor,
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: TextComponents(
                            text: "Homme",
                            textFamily: "BebasNeue",
                            fontSize: 18,
                            color: isMan ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                    Space(),
                    InkWell(
                      onTap: () {
                        setState(() {
                          isMan = false;
                          isWoman = true;
                          isChild = false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        height: 40,
                        decoration: BoxDecoration(
                          color: isWoman ? mainColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isWoman ? Colors.transparent : mainColor,
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: TextComponents(
                            text: "Femme",
                            textFamily: "BebasNeue",
                            fontSize: 18,
                            color: isWoman ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                    Space(),
                    InkWell(
                      onTap: () {
                        setState(() {
                          isMan = false;
                          isWoman = false;
                          isChild = true;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        height: 40,
                        decoration: BoxDecoration(
                          color: isChild ? mainColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isChild ? Colors.transparent : mainColor,
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: TextComponents(
                            text: "Enfant",
                            textFamily: "BebasNeue",
                            fontSize: 18,
                            color: isChild ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(Filtre());
                  },
                  child: Icon(
                    Icons.filter_list,
                    size: 30,
                  ),
                ),
              ],
            ),
            Space(),
            Container(
              height: MediaQuery.of(context).size.height * 0.2,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: greyColor2,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Space(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(
                  text: "Catégories",
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                TextComponents(
                  text: "Voir tout",
                  fontSize: 16,
                  color: mainColor,
                ),
              ],
            ),
            Space(),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  CategoryBox("T-shirts", context, "assets/images/tshirt.jpg"),
                  CategoryBox(
                      "Pantalons", context, "assets/images/pantalon.jpg"),
                  CategoryBox(
                      "Chaussures", context, "assets/images/chaussure.jpg"),
                  CategoryBox("Jeans", context, "assets/images/jeans.jpg"),
                  CategoryBox("Vestes", context, "assets/images/veste.jpg"),
                  CategoryBox("Robes", context, "assets/images/robe.jpg"),
                  CategoryBox(
                      "Accessoires", context, "assets/images/accessoire.jpg"),
                ],
              ),
            ),
            Space(),
            TextComponents(
                text: "Tous les produits",
                fontSize: 20,
                fontWeight: FontWeight.bold),
            Space(),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(productName.length, (index) {
                return Container(
                  width: MediaQuery.of(context).size.width / 2 - 20,
                  child: ProduitsBox(context, productName[index], "13 Reviews",
                      "3000", "2500", productImages[index]),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
