import 'package:ecommerceprojet/app/modules/home_product.dart/View/home_Product.dart';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:ecommerceprojet/app/components/button_components.dart';
import 'package:ecommerceprojet/app/components/space.dart';
import 'package:ecommerceprojet/app/components/text_components.dart';
import 'package:get/get.dart';

class SuccessfulPayement extends StatefulWidget {
  const SuccessfulPayement({super.key});

  @override
  State<SuccessfulPayement> createState() => _SuccessfulPayementState();
}

class _SuccessfulPayementState extends State<SuccessfulPayement>
    with SingleTickerProviderStateMixin {
  late final ConfettiController _confettiController;
  late final AnimationController _animationController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );
    _animationController.forward();
    _confettiController.play();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          "Payement",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Contenu principal
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: Image.asset(
                      "assets/images/success.png",
                      width: 150,
                      height: 150,
                    ),
                  ),
                  const Space(height: 32),
                  TextComponents(
                    text: "Payement réussie !",
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  Space(height: 16),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: TextComponents(
                      text:
                          "Votre paiement a été effectué avec succès. Merci pour votre achat !",
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: Colors.grey,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Space(height: 50),
                  GestureDetector(
                    onTap: () {
                      // Action à effectuer lors du tap
                      Get.offAll(HomeProduct());
                    },
                    child: ButtonComponents(
                      textButton: "Retour à l'accueil",
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Confettis (arrière-plan)
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              // emissionFrequency: 0.05, // Ajustez la fréquence d'émission des confettis
              emissionFrequency: 0.05,
              // nombre de particules
              numberOfParticles: 50,
              // angle de la direction des confettis
              particleDrag: 0.05,
              // angle de la direction des confettis
              // durée de vie des confettis
              shouldLoop: true,

              // force de l'explosion des confettis
              gravity: 0.1,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
