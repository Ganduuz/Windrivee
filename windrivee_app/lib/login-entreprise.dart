import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'depencies/theme_bloc.dart';
import '/depencies/theme_state.dart';
import '/AccueilEntreprise.dart';  // Remplace avec le chemin correct

class LoginEntreprise extends StatefulWidget {
  @override
  _LoginEntrepriseState createState() => _LoginEntrepriseState();
}

class _LoginEntrepriseState extends State<LoginEntreprise> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Connexion réussie')));
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    final themeState = context.watch<ThemeBloc>().state;

    return Scaffold(
      appBar: AppBar(title: Text('Espace Entreprise'), backgroundColor: Color(0xFFFFA500)),
      backgroundColor: themeState.isDarkMode ? Colors.black : Colors.white, // Fond dynamique en fonction du mode
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image juste après la AppBar
            Container(
              width: double.infinity,
              height: screenHeight * 0.17,
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/background-login.png',
                fit: BoxFit.cover,
                height: screenHeight * 0.3,
                width: double.infinity,
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 100,
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/logo-windrive.png',
                fit: BoxFit.contain,
                height: screenWidth * 0.2,
                width: double.infinity,
              ),
            ),
            SizedBox(height: 20),
            // Texte "Bienvenue"
            Text(
              'Bienvenue',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: screenWidth * 0.06,
                color: themeState.isDarkMode ? Colors.white : Colors.black, // Couleur de texte selon le mode
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            // Texte explicatif
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  fontSize: screenWidth * 0.04,
                  color: themeState.isDarkMode ? Colors.white70 : Colors.black54,
                ),
                children: [
                  TextSpan(
                    text: 'Veuillez vous connecter avec votre compte WinDrive\n',
                    style: TextStyle(fontWeight: FontWeight.normal),
                  ),
                  TextSpan(
                    text: 'Espace Entreprise',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            // Formulaire de connexion
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Zone de texte pour l'email
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: 'SIRET',
                        labelStyle: TextStyle(color: themeState.isDarkMode ? Colors.white70 : Colors.black54),
                        filled: true,
                        fillColor: themeState.isDarkMode ? Colors.black45 : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.blue, width: 2),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer un numéro de SIRET';
                        }
                        // Expression régulière pour valider un numéro de SIRET (14 chiffres)
                        if (!RegExp(r'^\d{14}$').hasMatch(value)) {
                          return 'Le numéro de SIRET doit comporter 14 chiffres';
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: screenHeight * 0.05),
                    // Zone de texte pour le mot de passe
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Mot de Passe',
                        labelStyle: TextStyle(color: themeState.isDarkMode ? Colors.white70 : Colors.black54),
                        filled: true,
                        fillColor: themeState.isDarkMode ? Colors.black45 : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.blue, width: 2),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer votre mot de passe';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: screenHeight * 0.06),
                    // Bouton de connexion
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AccueilEntreprise()),
                        );
                      },

                      child: Text(
                        'Se Connecter',
                        style: TextStyle(
                          fontSize: 17, // Augmenter la taille du texte
                          fontWeight: FontWeight.bold, // Mettre le texte en gras si tu veux
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(screenWidth * 0.5, 40), // Largeur dynamique
                        backgroundColor: Colors.white, // Couleur de fond
                        foregroundColor: Color(0xFFFFA500), // Couleur du texte
                        side: BorderSide(color: Color(0xFFFFA500), width: 2), // Bordure orange
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10), // Bord arrondi pour le bouton
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
