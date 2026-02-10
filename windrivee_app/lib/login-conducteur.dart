import 'package:flutter/material.dart';
import 'AccueilConducteur.dart';
class LoginConducteur extends StatefulWidget {
  @override
  _LoginConducteurState createState() => _LoginConducteurState();
}

class _LoginConducteurState extends State<LoginConducteur> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      // Affiche un message de succès en cas de validation
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Connexion réussie')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Utilisation de MediaQuery pour obtenir la taille de l'écran
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text('Espace Conducteur'),
        backgroundColor: Color(0xFFFFA500),
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Image juste après la AppBar
              Container(
                width: double.infinity,
                height: screenHeight * 0.17, // Utilisation d'un pourcentage de la hauteur de l'écran
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/background-login.png',
                  fit: BoxFit.cover,
                  height: screenHeight * 0.3, // Dynamique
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
                  height: screenWidth * 0.2, // Utilisation de la largeur de l'écran pour adapter l'image
                  width: double.infinity,
                ),
              ),
              SizedBox(height: 20),
              // Texte "Bienvenue"
              Text(
                'Bienvenue',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: screenWidth * 0.06, // Dynamique en fonction de la largeur de l'écran
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              // Texte explicatif
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: screenWidth * 0.04, // Dynamique en fonction de la largeur de l'écran
                    color: Colors.black54,
                  ),
                  children: [
                    TextSpan(
                      text: 'Veuillez vous connecter avec votre compte WinDrive\n',
                      style: TextStyle(fontWeight: FontWeight.normal),
                    ),
                    TextSpan(
                      text: 'Espace conducteur',
                      style: TextStyle(fontWeight: FontWeight.bold), // Met en gras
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
                          labelText: 'Adresse Email',
                          labelStyle: TextStyle(color: Colors.black54),
                          filled: true,
                          fillColor: Colors.white,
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
                            return 'Veuillez entrer votre email';
                          }
                          if (!RegExp(r"^[a-zA-Z0-9]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value)) {
                            return 'Veuillez entrer un email valide';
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
                          labelStyle: TextStyle(color: Colors.black54),
                          filled: true,
                          fillColor: Colors.white,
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
                      SizedBox(height: screenHeight * 0.02),
                      // Mot de passe oublié
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            // Fonctionnalité pour "Mot de passe oublié"
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Rediriger vers la réinitialisation du mot de passe')));
                          },
                          child: Text(
                            'Mot de passe oublié ?',
                            style: TextStyle(
                              color: Color(0xFFFFA500),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.05),
                      // Bouton de connexion
                      ElevatedButton(
                        onPressed: () {
                          _submitForm(); // Appeler d'abord ta fonction pour soumettre le formulaire
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => AccueilConducteur()),
                          );
                        },
                        child: Text(
                          'Se Connecter',
                          style: TextStyle(
                            fontSize: 17, // Augmenter la taille du texte
                            fontWeight: FontWeight.bold, // Mettre le texte en gras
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
      ),
    );
  }
}
