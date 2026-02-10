import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MonProfilPageEntreprise extends StatefulWidget {
  @override
  _MonProfilPageEntrepriseState createState() => _MonProfilPageEntrepriseState();
}

class _MonProfilPageEntrepriseState extends State<MonProfilPageEntreprise> {
  final _formKey = GlobalKey<FormState>();

  // Contrôleurs des champs (vides)
  final TextEditingController _siretController = TextEditingController();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _adresseController = TextEditingController();
  final TextEditingController _telController = TextEditingController();
  final TextEditingController _mailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isLargeScreen = screenWidth > 600; // Pour différencier mobile/tablette

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA500),
        title: Text(
          "Mon Profil",
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isLargeScreen ? screenWidth * 0.2 : 20, // Ajuste le padding sur grand écran
              vertical: 20,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Avatar avec modification
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: isLargeScreen ? 70 : 50,
                          backgroundImage: AssetImage('assets/images/logo-windrive.png'),
                          backgroundColor: Colors.grey[300],
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: isLargeScreen ? 22 : 18,
                            backgroundColor: Colors.blueAccent,
                            child: Icon(Icons.camera_alt, color: Colors.white, size: isLargeScreen ? 24 : 20),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  // Carte contenant les champs
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          _buildTextField("SIRET", _siretController, Icons.confirmation_number, isLargeScreen),
                          _buildTextField("Nom de l'entreprise", _nomController, Icons.business, isLargeScreen),
                          _buildTextField("Adresse", _adresseController, Icons.location_on, isLargeScreen),
                          _buildTextField("Numéro de téléphone", _telController, Icons.phone, isLargeScreen),
                          _buildTextField("E-mail", _mailController, Icons.email, isLargeScreen),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  // Bouton Enregistrer responsive
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: EdgeInsets.symmetric(vertical: isLargeScreen ? 18 : 16),
                        elevation: 4,
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Modifications enregistrées"),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      child: Text(
                        "Enregistrer",
                        style: GoogleFonts.montserrat(
                          fontSize: isLargeScreen ? 18 : 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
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

  // Widget pour créer un champ de texte responsive
  Widget _buildTextField(String label, TextEditingController controller, IconData icon, bool isLargeScreen) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        style: TextStyle(fontSize: isLargeScreen ? 18 : 16),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent, size: isLargeScreen ? 28 : 24),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Veuillez entrer $label";
          }
          return null;
        },
      ),
    );
  }
}
