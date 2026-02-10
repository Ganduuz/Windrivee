import 'package:flutter/material.dart';
import '/login-conducteur.dart';  // Remplace avec le chemin correct
import '/login-entreprise.dart';  // Remplace avec le chemin correct
import '/register.dart';  // Remplace avec le chemin correct
import '/ConditionsGénérales.dart';  // Remplace avec le chemin correct

class Login extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;  // Largeur de l'écran
    double screenHeight = MediaQuery.of(context).size.height;  // Hauteur de l'écran

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: 24.0), // Ajuste l'espacement horizontal
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Container(
              width: double.infinity,
              height: screenHeight * 0.3,  // Hauteur dynamique basée sur la taille de l'écran
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/background-acceuil.png',
                fit: BoxFit.contain,
                height: screenHeight * 0.2,  // Ajuste la hauteur de l'image
              ),
            ),
            SizedBox(height: screenHeight * 0.05),  // Espacement ajusté en fonction de la hauteur de l'écran

            // Texte de bienvenue
            Text(
              'Bienvenue sur Windrivee',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: screenWidth * 0.05,  // Taille de la police ajustée à la largeur de l'écran
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20),

            // Boutons personnalisés
            CustomButton(
              label: 'Se connecter comme Conducteur',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginConducteur()),
                );
              },
              margin: EdgeInsets.symmetric(vertical: 10),
              color: Color(0xFFFF6B00),
            ),
            SizedBox(height: 20),
            CustomButton(
              label: 'Se connecter comme Entreprise',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginEntreprise()),
                );
              },
              margin: EdgeInsets.symmetric(vertical: 10),
              color: Color(0xFFFF6B00),
            ),
            SizedBox(height: 20),
            CustomButton(
              label: 'S\'inscrire',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InscriptionScreen()),
                );
              },
              margin: EdgeInsets.symmetric(vertical: 10),
              color: Colors.white,
              width: double.infinity,
              border: Border.all(color: Colors.grey, width: 1),
            ),

            // Lien vers les conditions générales en bas
            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                // Navigation vers la page des conditions générales
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ReglesGeneralesPage()),
                );
              },
              child: Text(
                "Conditions Générales",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  decoration: TextDecoration.underline, // Texte souligné pour indiquer qu'il est cliquable
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final EdgeInsetsGeometry margin;
  final Color color;
  final double? width;
  final Border? border;

  CustomButton({
    required this.label,
    required this.onPressed,
    required this.margin,
    required this.color,
    this.width,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      margin: margin,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: border,
        boxShadow: color == Colors.white
            ? [] // Pas d'ombre pour le bouton blanc
            : [
          BoxShadow(
            color: color.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
            side: border?.top ?? BorderSide.none,
          ),
          padding: EdgeInsets.symmetric(vertical: 16),
          elevation: color == Colors.white ? 0 : 5,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
            color: color == Colors.white ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }
}