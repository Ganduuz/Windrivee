import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MonProfilPageConducteur extends StatefulWidget {
  @override
  _MonProfilPageConducteurState createState() => _MonProfilPageConducteurState();
}

class _MonProfilPageConducteurState extends State<MonProfilPageConducteur> {
  // Informations utilisateur
  String nom = "John Doe";
  String email = "johndoe@example.com";
  String telephone = "+1234567890";
  String vehicule = "Tesla Model 3";
  String dateInscription = "01 Janvier 2022";
  String rib = "FR76 3000 6000 0112 3456 7890 189";
  String adresse = "10 rue des Lilas, 75000 Paris";
  String permis = "123456789";
  String typeVehicule = "Citadine";

  // Contrôleurs de texte
  TextEditingController nomController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController telephoneController = TextEditingController();
  TextEditingController vehiculeController = TextEditingController();
  TextEditingController ribController = TextEditingController();
  TextEditingController adresseController = TextEditingController();
  TextEditingController permisController = TextEditingController();

  // Liste des types de véhicules
  final List<String> typesVehicule = ["Citadine", "Berline", "Camion"];

  @override
  void initState() {
    super.initState();
    nomController.text = nom;
    emailController.text = email;
    telephoneController.text = telephone;
    vehiculeController.text = vehicule;
    ribController.text = rib;
    adresseController.text = adresse;
    permisController.text = permis;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA500),
        title: Text(
          "Mon Profil",
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Détails du profil",
                    style: GoogleFonts.montserrat(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 20),

                  // Informations personnelles
                  Text(
                    "Informations personnelles",
                    style: GoogleFonts.montserrat(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildProfileInfo("Nom", nom),
                  _buildProfileInfo("Email", email),
                  _buildProfileInfo("Téléphone", telephone),
                  _buildProfileInfo("Adresse", adresse),
                  _buildProfileInfo("Date d'inscription", dateInscription),
                  _buildProfileInfo("Numéro de permis", permis),

                  SizedBox(height: 20),

                  // Informations véhicule
                  Text(
                    "Véhicule",
                    style: GoogleFonts.montserrat(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildProfileInfo("Véhicule", vehicule),
                  _buildProfileInfo("Type de véhicule", typeVehicule),

                  SizedBox(height: 20),

                  // Informations bancaires
                  Text(
                    "Identité bancaire",
                    style: GoogleFonts.montserrat(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildProfileInfo("RIB", rib),

                  SizedBox(height: 20),

                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        _showEditDialog();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      ),
                      child: Text(
                        "Modifier Profil",
                        style: GoogleFonts.montserrat(fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget pour afficher une ligne avec un label et une valeur
  Widget _buildProfileInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.montserrat(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: GoogleFonts.montserrat(
                fontSize: 16,
                color: Colors.black54,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // Afficher la boîte de dialogue pour modifier les informations
  void _showEditDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Modifier les informations"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                _buildTextField("Nom", nomController),
                _buildTextField("Email", emailController),
                _buildTextField("Téléphone", telephoneController),
                _buildTextField("Véhicule", vehiculeController),
                _buildTextField("Adresse", adresseController),
                _buildTextField("Numéro de permis", permisController),
                _buildTextField("RIB", ribController),

                // ✅ Type de véhicule placé à la fin du formulaire
                _buildDropdownField(),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Annuler", style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  nom = nomController.text;
                  email = emailController.text;
                  telephone = telephoneController.text;
                  vehicule = vehiculeController.text;
                  adresse = adresseController.text;
                  permis = permisController.text;
                  rib = ribController.text;
                });
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: Text("Enregistrer", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // Widget pour construire un champ de texte
  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  // Widget pour construire la liste déroulante (dropdown)
  Widget _buildDropdownField() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        value: typeVehicule,
        items: typesVehicule.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (String? newValue) {
          if (newValue != null) {
            setState(() {
              typeVehicule = newValue;
            });
          }
        },
        decoration: InputDecoration(
          labelText: "Type de véhicule",
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
