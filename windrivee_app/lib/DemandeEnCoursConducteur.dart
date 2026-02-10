import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DemandesEnCoursPageConducteur extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA500),
        title: Text(
          "Demandes en Cours",
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Demandes en cours",
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20), // Espacement entre les éléments

            // Liste des demandes
            Expanded(
              child: ListView.builder(
                itemCount: 5, // Remplacer par le nombre dynamique de demandes
                itemBuilder: (context, index) {
                  return _buildDemandeCard(
                    "Demande #${index + 1}",
                    "En attente de confirmation",
                    Icons.pending_actions,
                    Colors.orange,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour afficher une carte avec les détails d'une demande
  Widget _buildDemandeCard(String title, String status, IconData icon, Color color) {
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
          // Ajouter une action lorsque l'utilisateur clique sur la demande
          // Par exemple, afficher des détails de la demande
        },
      ),
    );
  }
}
