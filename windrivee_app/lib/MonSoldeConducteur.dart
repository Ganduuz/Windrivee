import 'package:flutter/material.dart';

class MonSoldePageConducteur extends StatelessWidget {
  final double soldeActuel = 150.0; // Exemple de solde actuel

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mon Solde"),
        backgroundColor: Color(0xFFFFA500), // Couleur principale de l'app
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Affichage du solde avec un design moderne
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xFFFFA500).withOpacity(0.1),
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    "Solde actuel",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "€${soldeActuel.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFFFA500), // Couleur principale de l'app
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Message d'information avec un design plus moderne
            Text(
              "Vous pouvez lancer un virement uniquement à la fin de votre mission, après la validation de l'entreprise.",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            SizedBox(height: 30),

            // Bouton de transfert moderne
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Logique de transfert ici
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text("Virement"),
                        content: Text("Votre virement a été lancé !"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text("OK"),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Text(
                  "Transférer",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFFA500), // Couleur principale de l'app
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  elevation: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
