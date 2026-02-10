import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'MonProfilEntreprise.dart';
import 'MesCampagnes.dart';
import 'DemandesEnCours.dart';
import 'CandidaturesEnCours.dart';



class AccueilEntreprise extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menu latéral
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.white, // La couleur de fond est bleue
                image: DecorationImage(
                  image: AssetImage('assets/images/logo-windrive.png'),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  Text(
                    "Windrive Entreprise",
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: Icon(Icons.dashboard, color: Colors.blueAccent),
              title: Text("Tableau de bord"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AccueilEntreprise()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.person, color: Colors.blueAccent),
              title: Text("Mon Profil"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MonProfilPageEntreprise()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.campaign, color: Colors.blueAccent),
              title: Text("Mes campagnes"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MesCampagnesPage()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.pending_actions, color: Colors.blueAccent),
              title: Text("Demandes en cours"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DemandesEnCoursPage()),
                );
              },
            ),

            // Ajout de l'option "Candidatures en attente"
            ListTile(
              leading: Icon(Icons.hourglass_empty, color: Colors.blueAccent),
              title: Text("Candidatures en attente"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CandidaturesEnCoursPage()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.logout, color: Colors.redAccent),
              title: Text("Déconnexion"),
              onTap: () {
                // Ajoute la logique de déconnexion ici
              },
            ),
          ],
        ),
      ),


      // Barre supérieure
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA500),
        title: Text(
          "Espace Entreprise",
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.settings, color: Colors.white),
            onPressed: () {Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MonProfilPageEntreprise()),
            );},
          ),
        ],
      ),

      // Corps de la page
      body: Padding(
        padding: EdgeInsets.all(16), // Utilisation de 16px pour le padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bienvenue, Entreprise !",
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20), // 20px entre les éléments

            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // 2 colonnes pour les cartes
                crossAxisSpacing: 20, // Espace horizontal entre les cartes
                mainAxisSpacing: 20, // Espace vertical entre les cartes
                children: [
                  _buildDashboardCard(
                      "Véhicules actifs", "15", Icons.directions_car, Colors.blue),
                  _buildDashboardCard(
                      "Publicités affichées", "8,200", Icons.poll, Colors.green),
                  _buildDashboardCard(
                      "Zones couvertes", "12 villes", Icons.location_on, Colors.orange),
                  _buildDashboardCard(
                      "Demandes de partenariat en attente", "5", Icons.handshake, Colors.red),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  // Widget pour les cartes du tableau de bord
  Widget _buildDashboardCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16), // Utilisation de 16px pour le padding
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: color),
            SizedBox(height: 10), // 10px entre l'icône et le texte
            Text(
              value,
              style: GoogleFonts.montserrat(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
