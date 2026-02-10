import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DemandesEnCoursPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Demandes en cours",
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFFFFA500), // Nouvelle couleur primaire
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Titre section
              Text(
                "Vos demandes en cours",
                style: GoogleFonts.montserrat(
                  fontSize: MediaQuery.of(context).size.width > 600 ? 24 : 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),

              // Liste des demandes
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,  // Remplacez par le nombre de demandes
                itemBuilder: (context, index) {
                  return DemandeCard();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DemandeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: MediaQuery.of(context).size.width > 600 ? 40 : 30,
              backgroundColor: Color(0xFF00B0FF), // Nouvelle couleur primaire
              child: Icon(Icons.local_taxi, color: Colors.white, size: 30),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Demande #${1 + 0}", // Remplacez par un numéro dynamique
                    style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Ville : Paris",
                    style: GoogleFonts.montserrat(fontSize: 14, color: Colors.grey[600]),
                  ),
                  Text(
                    "Date début : 01/02/2025",
                    style: GoogleFonts.montserrat(fontSize: 14, color: Colors.grey[600]),
                  ),
                  Text(
                    "Date fin : 15/02/2025",
                    style: GoogleFonts.montserrat(fontSize: 14, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      // Action sur le bouton, par exemple ouvrir la fiche de la demande
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFA500), // Nouvelle couleur primaire
                      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      "Voir Détails",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
