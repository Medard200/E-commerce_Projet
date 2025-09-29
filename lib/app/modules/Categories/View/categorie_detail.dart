import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/app/modules/home_product.dart/Controller/controller.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CategorieDetail extends StatefulWidget {
  String productName;
  CategorieDetail({super.key, required this.productName});

  @override
  State<CategorieDetail> createState() => _CategorieDetailState();
}

class _CategorieDetailState extends State<CategorieDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: TextComponents(
          text: widget.productName,
          fontSize: 20,
          fontWeight: FontWeight.w900,
        ),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(6, (index) {
                return Container(
                  width: MediaQuery.of(context).size.width / 2 - 20,
                  child: ProduitsBox(context, "Rolex", "13 Reviews", "3000",
                      "2500", productImages[index]),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
