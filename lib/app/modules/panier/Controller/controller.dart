import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:flutter/material.dart';

CustomProductBox(
  String productName,
  String productDescription,
  int price,
) {
  return Column(
    children: [
      Row(
        children: [
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
                color: Color(0xFFefefef),
                borderRadius: BorderRadius.circular(15)),
            child: Icon(Icons.shopping_bag, color: Colors.black, size: 50),
          ),
          Space(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextComponents(
                      text: productName,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                    // "Ajouter l'icone de croix pour supprimer"
                    Icon(Icons.close, size: 20),
                  ],
                ),
                TextComponents(
                  text: productDescription,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
                Space(height: 5),
                Row(
                  children: [
                    TextComponents(text: "$price Fcfa"),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Icon(Icons.remove,
                                size: 20, color: Colors.black),
                          ),
                        ),
                        Space(),
                        TextComponents(
                          text: "01",
                          fontWeight: FontWeight.bold,
                        ),
                        Space(),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child:
                                Icon(Icons.add, size: 20, color: Colors.black),
                          ),
                        )
                      ],
                    )
                  ],
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                )
              ],
            ),
          )
        ],
      ),
      Divider(),
      Space(),
    ],
  );
}
