import 'package:flutter/material.dart';

class InscriptionScreen extends StatefulWidget {
  const InscriptionScreen({super.key});

  @override
  _InscriptionScreenState createState() => _InscriptionScreenState();
}

class _InscriptionScreenState extends State<InscriptionScreen> {
  bool isConducteur = true; // Par défaut, l'utilisateur s'inscrit en tant que conducteur

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController(); // Nom ou SIRET
  final TextEditingController _companyNameController = TextEditingController(); // Nom de l'entreprise
  final TextEditingController _siretController = TextEditingController(); // SIRET

  // Fonction de soumission du formulaire
  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      // Traite l'inscription
      // Par exemple : envoie les données à un API ou enregistre dans une base de données
      print('Inscription réussie');
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width; // Obtenir la largeur de l'écran

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inscription'),
        backgroundColor: Color(0xFFFFA500),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05, vertical: 24.0), // Padding dynamique
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Affichage du logo
              Container(
                width: screenWidth * 0.8, // Largeur dynamique du logo
                height: screenWidth * 0.4, // Ajustement de la hauteur du logo
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/logo-windrive.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),

              // Choix entre Conducteur ou Entreprise avec des boutons plus modernes
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ChoiceChip(
                    label: Text('Conducteur'),
                    selected: isConducteur,
                    onSelected: (selected) {
                      setState(() {
                        isConducteur = selected;
                      });
                    },
                    selectedColor: Color(0xFFFFA500),
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(
                      color: isConducteur ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  const SizedBox(width: 20),
                  ChoiceChip(
                    label: Text('Entreprise'),
                    selected: !isConducteur,
                    onSelected: (selected) {
                      setState(() {
                        isConducteur = !selected;
                      });
                    },
                    selectedColor: Color(0xFFFFA500),
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(
                      color: !isConducteur ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Formulaire d'inscription
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Nom (commune pour les deux types)
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: isConducteur ? 'Nom' : 'SIRET', // Changement ici
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Veuillez entrer un nom ou un SIRET';
                        }
                        if (!isConducteur && value!.length != 14) {
                          return 'Le numéro SIRET doit comporter 14 chiffres';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),

                    // Email
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(labelText: 'Email'),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Veuillez entrer votre email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),

                    // Mot de passe
                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(labelText: 'Mot de passe'),
                      obscureText: true,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Veuillez entrer votre mot de passe';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    // Champs spécifiques pour le conducteur ou l'entreprise
                    if (!isConducteur) ...[
                      // Nom de l'entreprise
                      TextFormField(
                        controller: _companyNameController,
                        decoration: InputDecoration(labelText: 'Nom de l\'entreprise'),
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'Veuillez entrer le nom de l\'entreprise';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),


                      const SizedBox(height: 20),
                    ] else ...[
                      // Champs spécifiques pour le conducteur
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Numéro de permis'),
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'Veuillez entrer votre numéro de permis';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Bouton de soumission
                    ElevatedButton(
                      onPressed: _submitForm,
                      child: Text(
                        "S'inscrire", // Correction du texte du bouton
                        style: TextStyle(
                          fontSize: 17, // Augmenter la taille du texte
                          fontWeight: FontWeight.bold, // Mettre le texte en gras
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50), // Largeur dynamique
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
            ],
          ),
        ),
      ),
    );
  }
}
