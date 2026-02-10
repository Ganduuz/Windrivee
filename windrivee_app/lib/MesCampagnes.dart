import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MesCampagnesPage extends StatefulWidget {
  @override
  _MesCampagnesPageState createState() => _MesCampagnesPageState();
}

class _MesCampagnesPageState extends State<MesCampagnesPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController _searchController = TextEditingController();

  // Liste fictive des véhicules actifs et des conducteurs
  List<Map<String, String>> vehiculesActifs = [
    {
      "image": "assets/images/driver1.jpg",
      "nom": "Ahmed Ben Ali",
      "ville": "Paris",
      "tel": "+33 6 12 34 56 78",
      "mail": "ahmed.benali@email.com",
      "numPub": "PUB-12345",
      "dateDebut": "01/03/2024",
      "dateFin": "01/06/2024",
      "typeVehicule": "Berline",
    },
    {
      "image": "assets/images/driver2.jpg",
      "nom": "Sophie Dupont",
      "ville": "Lyon",
      "tel": "+33 7 98 76 54 32",
      "mail": "sophie.dupont@email.com",
      "numPub": "PUB-67890",
      "dateDebut": "15/02/2024",
      "dateFin": "15/05/2024",
      "typeVehicule": "Citadine",
    },
  ];

  List<Map<String, String>> filteredVehicules = [];

  // Champs du formulaire de demande
  String? villeDemandee;
  DateTime? dateDebut;
  DateTime? dateFin;
  String? typeVehicule;

  List<String> typesVehicules = ["Berline", "Citadine", "Camion"];

  // Liste des villes avec leurs codes départementaux
  List<Map<String, String>> villes = [
    {"ville": "Paris", "code": "75"},
    {"ville": "Marseille", "code": "13"},
    {"ville": "Lyon", "code": "69"},
    {"ville": "Toulouse", "code": "31"},
    {"ville": "Nice", "code": "06"},
    {"ville": "Nantes", "code": "44"},
    {"ville": "Strasbourg", "code": "67"},
    {"ville": "Montpellier", "code": "34"},
    {"ville": "Bordeaux", "code": "33"},
    {"ville": "Lille", "code": "59"},
    {"ville": "Rennes", "code": "35"},
    {"ville": "Reims", "code": "51"},
    {"ville": "Le Havre", "code": "76"},
    {"ville": "Saint-Étienne", "code": "42"},
    {"ville": "Toulon", "code": "83"},
    {"ville": "Angers", "code": "49"},
    {"ville": "Grenoble", "code": "38"},
    {"ville": "Dijon", "code": "21"},
    {"ville": "Aix-en-Provence", "code": "13"},
    {"ville": "Le Mans", "code": "72"},
    {"ville": "Amiens", "code": "80"},
    {"ville": "Brest", "code": "29"},
    {"ville": "Tours", "code": "37"},
    {"ville": "Limoges", "code": "87"},
    // Ajoutez d'autres villes selon vos besoins
  ];

  @override
  void initState() {
    super.initState();
    filteredVehicules = vehiculesActifs;  // Initialiser la liste filtrée avec toutes les données.
    _searchController.addListener(() {
      filterVehicules();
    });
  }

  void filterVehicules() {
    setState(() {
      filteredVehicules = vehiculesActifs.where((vehicule) {
        return vehicule["nom"]!.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            vehicule["ville"]!.toLowerCase().contains(_searchController.text.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isLargeScreen = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA500),
        title: Text("Mes Campagnes", style: GoogleFonts.montserrat(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.add_circle_outline, size: 28),
            onPressed: () => _showDemandeConducteurDialog(context),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: isLargeScreen ? 32.0 : 16.0),
        child: Column(
          children: [
            // Barre de recherche
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: "Rechercher un conducteur...",
                    hintStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon: Icon(Icons.search, color: Colors.orange),
                    contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    border: InputBorder.none, // Supprime les bordures par défaut
                    focusedBorder: InputBorder.none, // Supprime les bordures lors de la mise au point
                    enabledBorder: InputBorder.none, // Supprime les bordures quand activé
                  ),
                ),
              ),
            ),

            // Liste filtrée des conducteurs
            Text("Véhicules Actifs", style: GoogleFonts.montserrat(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),

            // Liste des conducteurs filtrée
            Expanded(
              child: ListView.builder(
                itemCount: filteredVehicules.length,
                itemBuilder: (context, index) {
                  return _buildConducteurCard(filteredVehicules[index], isLargeScreen);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour afficher un conducteur
  Widget _buildConducteurCard(Map<String, String> vehicule, bool isLargeScreen) {
    return GestureDetector(
      onTap: () => _showFicheDialog(context),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        margin: EdgeInsets.symmetric(vertical: 10),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: isLargeScreen ? 40 : 35,
                backgroundImage: AssetImage(vehicule["image"]!),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${vehicule["nom"]}",
                      style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Ville : ${vehicule["ville"]}",
                      style: GoogleFonts.montserrat(fontSize: 14, color: Colors.grey[600]),
                    ),
                    Text(
                      "Tel : ${vehicule["tel"]}",
                      style: GoogleFonts.montserrat(fontSize: 14, color: Colors.grey[600]),
                    ),
                    Text(
                      "Email : ${vehicule["mail"]}",
                      style: GoogleFonts.montserrat(fontSize: 14, color: Colors.grey[600]),
                    ),
                    Text(
                      "Publicité ID : ${vehicule["numPub"]}",
                      style: GoogleFonts.montserrat(fontSize: 14, color: Colors.blueAccent),
                    ),
                    Text(
                      "Durée : ${vehicule["dateDebut"]} → ${vehicule["dateFin"]}",
                      style: GoogleFonts.montserrat(fontSize: 14),
                    ),
                    Text(
                      "Type : ${vehicule["typeVehicule"]}",
                      style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.bold),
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

  // Fenêtre pour demander un nouveau conducteur
  void _showDemandeConducteurDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text("Demander un Conducteur", style: GoogleFonts.montserrat(fontSize: 20, fontWeight: FontWeight.bold)),
        content: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDropdownField("Ville demandée", villes.map((e) => "${e['ville']} (${e['code']})").toList(), (val) => villeDemandee = val),
                _buildDateField("Date début", (val) => dateDebut = val),
                _buildDateField("Date fin", (val) => dateFin = val),
                _buildDropdownField("Type de véhicule", typesVehicules, (val) => typeVehicule = val),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Annuler"),
            style: TextButton.styleFrom(
              foregroundColor: Color(0xFFFFA500), // Couleur du texte du bouton "Annuler"
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFFA500), // Couleur de fond du bouton "Envoyer"
            ),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Demande envoyée")));
                Navigator.pop(context);
              }
            },
            child: Text(
              "Envoyer",
              style: TextStyle(color: Colors.white), // Couleur du texte du bouton "Envoyer"
            ),
          ),
        ],
      ),
    );
  }
  void _showFicheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Fiche Mission",
                style: GoogleFonts.montserrat(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              _buildInfoRow("Nom", "Ahmed Ben Ali"),
              _buildInfoRow("Prénom", "Ahmed"),
              _buildInfoRow("Téléphone", "+33 6 12 34 56 78"),
              _buildInfoRow("Email", "ahmed.benali@email.com"),
              _buildInfoRow("Ville", "Paris"),
              _buildInfoRow("Kilométrage parcouru", "250 km"),
              _buildInfoRow("Solde", "€350"),
              _buildInfoRow("Date début", "01/01/2025"),
              _buildInfoRow("Date fin", "31/12/2025"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFFA500), // Couleur de fond du bouton
                  padding: EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: MediaQuery.of(context).size.width > 600 ? 40 : 30, // Padding responsive
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(
                  "Fermer",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: MediaQuery.of(context).size.width > 600 ? 18 : 16, // Taille de texte responsive
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            value,
            style: GoogleFonts.montserrat(fontSize: 16, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }




  // Widget pour créer un champ déroulant
  Widget _buildDropdownField(String label, List<String> options, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(labelText: label, border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // Ajout du radius ici
        ),),
        items: options.map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
        onChanged: onChanged,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Ce champ est requis';
          }
          return null;
        },
      ),
    );
  }

  // Widget pour créer un champ de date
  Widget _buildDateField(String label, Function(DateTime?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        decoration: InputDecoration(labelText: label, border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // Ajout du radius ici
        ),),
        readOnly: true,
        onTap: () async {
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2101),
          );
          if (pickedDate != null) {
            onChanged(pickedDate);
          }
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Ce champ est requis';
          }
          return null;
        },
      ),
    );
  }
}
