import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OffresProposeesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA500),
        title: Text(
          "Offres proposées",
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildOfferCard(
              context,
              "Livraison urgente à Paris",
              "50 €",
              "Description: Livraison urgente de documents importants. Départ immédiatement.",
            ),
            _buildOfferCard(
              context,
              "Transport de marchandises à Lyon",
              "120 €",
              "Description: Transport de marchandises à Lyon, avec chargement et déchargement.",
            ),
            _buildOfferCard(
              context,
              "Course régulière à Marseille",
              "80 €",
              "Description: Course régulière entre Marseille et Aix-en-Provence, horaires fixes.",
            ),
            _buildOfferCard(
              context,
              "Transport express à Toulouse",
              "70 €",
              "Description: Transport express, départ à 18h, livraison avant 20h.",
            ),
            _buildOfferCard(
              context,
              "Livraison de colis à Bordeaux",
              "40 €",
              "Description: Livraison de colis dans Bordeaux, aucun arrêt prévu.",
            ),
          ],
        ),
      ),
    );
  }

  // Fonction pour construire une carte d'offre
  Widget _buildOfferCard(BuildContext context, String title, String price, String description) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        title: Text(
          title,
          style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              price,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.green),
            ),
            SizedBox(height: 8),
            Text(
              description,
              style: GoogleFonts.montserrat(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.add_circle_outline, color: Colors.blue),
          onPressed: () {
            _showPostulerDialog(context);
          },
        ),
      ),
    );
  }

  // Fonction pour afficher un dialogue de confirmation pour postuler
  void _showPostulerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Postuler pour l'offre"),
          content: Text("Souhaitez-vous vraiment postuler pour cette offre ?"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Fermer le dialogue
              },
              child: Text(
                "Annuler",
                style: TextStyle(color: Color(0xFFFFA500)), // Appliquer la couleur au texte
              ),
            ),
            TextButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Color(0xFFFFA500)), // Fond orange
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Fermer le dialogue
                // Logique de postulation ici
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Vous avez postulé pour l'offre !")),
                );
              },
              child: Text(
                "Postuler",
                style: TextStyle(color: Colors.white), // Texte blanc
              ),
            ),
          ],
        );

      },
    );
  }
}
