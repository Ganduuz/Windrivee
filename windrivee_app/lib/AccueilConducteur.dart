import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'MonProfilConducteur.dart';
import 'DemandeEnCoursConducteur.dart';
import 'HistoriqueConducteur.dart';
import 'OffresConducteur.dart';
import 'MonSoldeConducteur.dart';

class AccueilConducteur extends StatelessWidget {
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
                color: Colors.white,
                image: DecorationImage(
                  image: AssetImage('assets/images/logo-windrive.png'),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  Text(
                    "Windrive Conducteur",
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
                  MaterialPageRoute(builder: (context) => AccueilConducteur()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.person, color: Colors.blueAccent),
              title: Text("Mon Profil"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MonProfilPageConducteur()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.work, color: Colors.blueAccent), // Icône pour les offres
              title: Text("Offres"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OffresProposeesPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.hourglass_top, color: Colors.blueAccent), // Icône pour les demandes en cours
              title: Text("Demandes en cours"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DemandesEnCoursPageConducteur()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.history, color: Colors.blueAccent),
              title: Text("Historique"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HistoriqueConducteurPage()),
                );
              },
            ),

            // Solde section
            ListTile(
              title: Text("Mon Solde"),

              leading: Icon(Icons.account_balance_wallet, color: Colors.green),
              onTap: () {
                // Redirection vers la page du solde
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MonSoldePageConducteur()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.logout, color: Colors.redAccent),
              title: Text("Déconnexion"),
              onTap: () {
                // Ajoute la déconnexion ici
              },
            ),
          ],
        ),
      ),


        // Barre supérieure
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA500),
        title: Text(
          "Espace Conducteur",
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
              MaterialPageRoute(builder: (context) =>  MonProfilPageConducteur
    ()),
            );}
          ),
        ],
      ),

      // Corps de la page
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bienvenue, Conducteur !",
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                children: [
                  _buildDashboardCard(
                      "Kilométrage parcouru", "250 km", Icons.directions_car, Colors.blue),
                  _buildDashboardCard(
                      "Courses disponibles", "5", Icons.local_taxi, Colors.green),
                  _buildDashboardCard(
                      "Demandes en attente", "3", Icons.pending, Colors.orange),
                  _buildDashboardCard(
                      "Taux de satisfaction", "98%", Icons.thumb_up, Colors.red),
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
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: color),
            SizedBox(height: 10),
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
