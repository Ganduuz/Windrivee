import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HistoriqueConducteurPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA500),
        title: Text(
          "Historique",
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Historique des Actions",
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20), // Espacement entre les éléments

            // Liste des actions passées
            Expanded(
              child: ListView.builder(
                itemCount: 5, // Remplacer par le nombre dynamique d'éléments
                itemBuilder: (context, index) {
                  return _buildHistoriqueCard(
                    "Campagne publicitaire #${index + 1}",
                    "Terminé - Paiement reçu",
                    Icons.history,
                    Colors.green,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour afficher une carte avec les détails d'une action passée
  Widget _buildHistoriqueCard(String title, String status, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, size: 30, color: color),
        title: Text(
          title,
          style: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          status,
          style: GoogleFonts.montserrat(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 20, color: Colors.black54),
        onTap: () {
          // Ajouter une action lorsque l'utilisateur clique sur l'historique
          // Par exemple, afficher les détails de l'action passée
        },
      ),
    );
  }
}
