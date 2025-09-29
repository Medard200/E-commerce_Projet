import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';

class Detail extends StatefulWidget {
  String path;
  Detail({super.key, required this.path});

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          "Détail du produit",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Stack(
            children: [
              Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: homeBgColor),
                  child:
                      Icon(Icons.shopping_cart, color: Colors.black, size: 25)),
              Positioned(
                right: 3,
                top: 0,
                child: Container(
                  height: 18,
                  width: 18,
                  decoration: BoxDecoration(
                    color: Colors.deepOrangeAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: TextComponents(
                      text: "3",
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            ],
          ),
          Space(
            width: 10,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(widget.path), fit: BoxFit.cover),
                  color: greyColor2,
                  borderRadius: BorderRadius.circular(10)),
            ),
            Space(),
            Row(
              children: [
                Icon(
                  Icons.star,
                  color: Colors.deepOrange,
                ),
                Icon(
                  Icons.star,
                  color: Colors.deepOrange,
                ),
                Icon(
                  Icons.star,
                  color: Colors.deepOrange,
                ),
                Icon(
                  Icons.star,
                  color: Colors.deepOrange,
                ),
                Icon(
                  Icons.star,
                  color: Colors.deepOrange,
                ),
                Space(),
                Text("(234 Avis)"),
              ],
            ),
            Space(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(
                  text: "T-shirt Homme",
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      child: Icon(Icons.favorite_border_outlined),
                    ),
                    Space(),
                    CircleAvatar(
                      radius: 15,
                      child: Icon(Icons.share),
                    ),
                    Space(),
                  ],
                )
              ],
            ),
            Space(
              height: 5,
            ),
            TextComponents(
                text:
                    "La Toyota Yaris 2022 est une citadine moderne, confortable et économique, parfaite pour vos déplacements urbains ou vos escapades. Elle offre 5 places, une boîte manuelle"),
            Space(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "3000",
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
                Space(
                  width: 5,
                ),
                Row(
                  children: [
                    TextComponents(
                      text: "2500",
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
              ],
            ),
            Space(),
            Divider(),
            TextComponents(
              text: "Selectionner la taille",
              fontWeight: FontWeight.bold,
            ),
            Space(height: 10),
            // Taille selection
            Row(
              children: [
                ChoiceChip(
                  label: Text('S'),
                  selected: false,
                  onSelected: (_) {},
                ),
                Space(width: 8),
                ChoiceChip(
                  label: Text('M'),
                  selected: false,
                  onSelected: (_) {},
                ),
                Space(width: 8),
                ChoiceChip(
                  label: Text('L'),
                  selected: false,
                  onSelected: (_) {},
                ),
                Space(width: 8),
                ChoiceChip(
                  label: Text('XL'),
                  selected: false,
                  onSelected: (_) {},
                ),
              ],
            ),
            Space(height: 20),
            // Couleur selection
            TextComponents(
              text: "Selectionner la Couleur",
              fontWeight: FontWeight.bold,
            ),
            Space(
              height: 5,
            ),
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                    border: Border.all(width: 2, color: Colors.grey.shade300),
                  ),
                ),
                Space(width: 10),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(width: 2, color: Colors.grey.shade300),
                  ),
                ),
                Space(width: 10),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(width: 2, color: Colors.grey.shade300),
                  ),
                ),
                Space(width: 10),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(width: 2, color: Colors.grey.shade300),
                  ),
                ),
              ],
            ),
            Space(height: 20),
            DefaultTabController(
                length: 3,
                child: Column(
                  children: [
                    TabBar(tabs: [
                      Text("Description"),
                      Text("Avis"),
                      Text("politique"),
                    ]),
                    Container(
                      height: 150,
                      child: TabBarView(children: [
                        Center(
                            child: TextComponents(
                                text: "text pour la description")),
                        Center(
                            child: TextComponents(text: "text pour les avis")),
                        Center(
                            child:
                                TextComponents(text: "text pour la politique")),
                      ]),
                    )
                  ],
                )),
            Space(),
            ButtonComponents(textButton: "Ajouter au parnier"),
          ],
        ),
      ),
    );
  }
}
