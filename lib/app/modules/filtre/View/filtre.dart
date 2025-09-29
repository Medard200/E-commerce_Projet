import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:ecommerceprojet/utiles/colors.dart';
import 'package:flutter/material.dart';

class Filtre extends StatefulWidget {
  Filtre({super.key});

  @override
  State<Filtre> createState() => _FiltreState();
}

class _FiltreState extends State<Filtre> {
  bool all = true;
  bool nike = false;
  bool polo = false;
  bool adidas = false;
  bool versace = false;
  bool vuitton = false;

  bool allGenres = true;
  bool isMan = false;
  bool isWoman = false;
  bool isChild = false;

  bool allSize = true;
  bool isS = false;
  bool isM = false;
  bool isL = false;

  final List<String> Category = [
    "T-shirts",
    "Pantalons",
    "Chaussures",
    "Jeans",
    "Vestes",
    "Robes",
    "Accessoires",
  ];
  RangeValues _currentRangeValues = const RangeValues(50, 500);

  String SelectedButton = "T-shirts";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        actions: [
          Icon(
            Icons.delete,
            size: 30,
          ),
          Space()
        ],
        title: TextComponents(
          text: "Filtre",
          fontSize: 20,
          fontWeight: FontWeight.w900,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextComponents(
              text: "Marques",
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            Space(
              height: 5,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        all = true;
                        nike = polo = adidas = versace = vuitton = false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      height: 40,
                      decoration: BoxDecoration(
                        color: all ? mainColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: all ? Colors.transparent : mainColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: TextComponents(
                          text: "Toutes",
                          textFamily: "BebasNeue",
                          fontSize: 18,
                          color: all ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Space(),
                  InkWell(
                    onTap: () {
                      setState(() {
                        nike = true;
                        all = polo = adidas = versace = vuitton = false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      height: 40,
                      decoration: BoxDecoration(
                        color: nike ? mainColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: nike ? Colors.transparent : mainColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: TextComponents(
                          text: "Nike",
                          textFamily: "BebasNeue",
                          fontSize: 18,
                          color: nike ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Space(),
                  InkWell(
                    onTap: () {
                      setState(() {
                        adidas = true;
                        all = polo = nike = versace = vuitton = false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      height: 40,
                      decoration: BoxDecoration(
                        color: adidas ? mainColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: adidas ? Colors.transparent : mainColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: TextComponents(
                          text: "adidas",
                          textFamily: "BebasNeue",
                          fontSize: 18,
                          color: adidas ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Space(),
                  InkWell(
                    onTap: () {
                      setState(() {
                        vuitton = true;
                        all = polo = adidas = versace = nike = false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      height: 40,
                      decoration: BoxDecoration(
                        color: vuitton ? mainColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: vuitton ? Colors.transparent : mainColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: TextComponents(
                          text: "Louis Vuitton",
                          textFamily: "BebasNeue",
                          fontSize: 18,
                          color: vuitton ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Space(),
                  InkWell(
                    onTap: () {
                      setState(() {
                        polo = true;
                        all = vuitton = adidas = versace = nike = false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      height: 40,
                      decoration: BoxDecoration(
                        color: polo ? mainColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: polo ? Colors.transparent : mainColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: TextComponents(
                          text: "polo",
                          textFamily: "BebasNeue",
                          fontSize: 18,
                          color: polo ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Space(),
                  InkWell(
                    onTap: () {
                      setState(() {
                        versace = true;
                        all = polo = adidas = vuitton = nike = false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      height: 40,
                      decoration: BoxDecoration(
                        color: versace ? mainColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: versace ? Colors.transparent : mainColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: TextComponents(
                          text: "versace",
                          textFamily: "BebasNeue",
                          fontSize: 18,
                          color: versace ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Space(),
            TextComponents(
              text: "Genres",
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            Space(
              height: 5,
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      allGenres = true;
                      isMan = false;
                      isWoman = false;
                      isChild = false;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    height: 40,
                    decoration: BoxDecoration(
                      color: allGenres ? mainColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: allGenres ? Colors.transparent : mainColor,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: TextComponents(
                        text: "Toutes",
                        textFamily: "BebasNeue",
                        fontSize: 18,
                        color: allGenres ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
                Space(),
                InkWell(
                  onTap: () {
                    setState(() {
                      allGenres = false;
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
                      allGenres = false;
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
                      allGenres = false;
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
            Space(),
            TextComponents(
              text: "Sélectionner le produit",
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            Space(
              height: 5,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.black12),
                  borderRadius: BorderRadius.circular(20)),
              child: DropdownButton(
                  value: SelectedButton,
                  isExpanded: true,
                  underline: SizedBox(),
                  elevation: 2,
                  borderRadius: BorderRadius.circular(20),
                  items: Category.map(
                    (String index) {
                      return DropdownMenuItem(value: index, child: Text(index));
                    },
                  ).toList(),
                  onChanged: (value) {
                    setState(() {
                      SelectedButton = value!;
                    });
                  }),
            ),
            Space(),
            TextComponents(
              text: "Sélectionner la taille",
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            Space(
              height: 5,
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      allSize = true;
                      isS = isL = isM = false;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    height: 40,
                    decoration: BoxDecoration(
                      color: allSize ? mainColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: allSize ? Colors.transparent : mainColor,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: TextComponents(
                        text: "Toutes",
                        textFamily: "BebasNeue",
                        fontSize: 18,
                        color: allSize ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
                Space(),
                InkWell(
                  onTap: () {
                    setState(() {
                      isM = true;
                      isS = isL = allSize = false;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    height: 40,
                    decoration: BoxDecoration(
                      color: isM ? mainColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: isM ? Colors.transparent : mainColor,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: TextComponents(
                        text: "S/38",
                        textFamily: "BebasNeue",
                        fontSize: 18,
                        color: isM ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
                Space(),
                InkWell(
                  onTap: () {
                    setState(() {
                      isL = true;
                      isS = allSize = isM = false;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    height: 40,
                    decoration: BoxDecoration(
                      color: isL ? mainColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: isL ? Colors.transparent : mainColor,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: TextComponents(
                        text: "2 XL",
                        textFamily: "BebasNeue",
                        fontSize: 18,
                        color: isL ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
                Space(),
                InkWell(
                  onTap: () {
                    setState(() {
                      isS = true;
                      isL = allSize = isM = false;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    height: 40,
                    decoration: BoxDecoration(
                      color: isS ? mainColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: isS ? Colors.transparent : mainColor,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: TextComponents(
                        text: "M/40",
                        textFamily: "BebasNeue",
                        fontSize: 18,
                        color: isS ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Space(),
            TextComponents(
              text: "Prix",
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            Space(
              height: 5,
            ),
            StatefulBuilder(
              builder: (context, setStateSB) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RangeSlider(
                      values: _currentRangeValues,
                      min: 0,
                      max: 1000,
                      divisions: 100,
                      activeColor: mainColor,
                      labels: RangeLabels(
                        _currentRangeValues.start.round().toString(),
                        _currentRangeValues.end.round().toString(),
                      ),
                      onChanged: (RangeValues values) {
                        setStateSB(() {
                          _currentRangeValues = values;
                        });
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextComponents(
                          text: "${_currentRangeValues.start.round()} €",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        TextComponents(
                          text: "${_currentRangeValues.end.round()} €",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
            Space(),
            TextComponents(
              text: "Selectionner la couleur",
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            Space(
              height: 10,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.brown,
                  radius: 15,
                ),
                Space(),
                CircleAvatar(
                  backgroundColor: Colors.grey,
                  radius: 15,
                ),
                Space(),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 15,
                ),
                Space(),
                CircleAvatar(
                  backgroundColor: Colors.green,
                  radius: 15,
                ),
                Space(),
                CircleAvatar(
                  backgroundColor: Colors.orange,
                  radius: 15,
                ),
                Space(),
                CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 15,
                ),
              ],
            ),
            Space(
              height: 120,
            ),
            ButtonComponents(
                textButton: "Appliquer le filtre",
                buttonColor: mainColor,
                buttonTextColor: Colors.white),
          ],
        ),
      ),
    );
  }
}
