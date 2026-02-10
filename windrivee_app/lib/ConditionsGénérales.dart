import 'package:flutter/material.dart';

class ReglesGeneralesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Règles Générales"),
        backgroundColor: Color(0xFFFFA500), // Couleur principale de l'app
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Affichage du logo en haut de la page
            Image.asset(
              'assets/images/logo-windrive.png',
              height: 100, // Ajuste la taille du logo si nécessaire
            ),
            SizedBox(height: 20),

            // Contenu des règles
            Text(
              "1. Le paiement sera effectué uniquement après validation par l'entreprise.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 10),
            Text(
              "2. Le calcul de la rémunération est automatique en fonction du kilométrage parcouru. Le tarif est de 0.12€/km pour l'Île-de-France et 0.10€/km pour les autres villes de France.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 10),
            Text(
              "3. Après l'acceptation de la mission, vous serez invité à vous rendre au local de l'entreprise avec votre véhicule pour fixer les stickers et panneaux publicitaires. Un GPS permettra de calculer les kilomètres parcourus.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 10),
            Text(
              "4. Une équipe prendra en charge le contrôle des véhicules pendant la mission pour s'assurer que les publicités sont bien fixées.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 10),
            Text(
              "5. À la fin de la mission (date de fin), vous devrez revenir au local de l'entreprise pour rendre la voiture dans son état d'origine.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 10),
            Text(
              "6. Le paiement sera effectué directement dans l'application. Vous recevrez également votre fiche de paie par e-mail après la fin de la mission, avec un délai de 5 jours pour effectuer l'opération.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 30),

            // Bouton pour plus d'informations ou accepter les règles

          ],
        ),
      ),
    );
  }
}
