import 'package:flutter/material.dart';

class CandidaturesEnCoursPage extends StatelessWidget {
  // Exemple de données de candidats avec les numéros de publicité
  final List<Map<String, String>> candidatures = [
    {'nom': 'Alice Dupont', 'numPub': '12345'},
    {'nom': 'Bob Martin', 'numPub': '67890'},
    {'nom': 'Charlie Lefevre', 'numPub': '54321'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Candidatures en cours"),
        centerTitle: true,
        backgroundColor:Color(0xFFFFA500),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return ListView.builder(
            itemCount: candidatures.length,
            itemBuilder: (context, index) {
              final candidature = candidatures[index];

              return Card(
                margin: EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: constraints.maxWidth * 0.05, // Responsive margin
                ),
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Candidat: ${candidature['nom']}",
                        style: TextStyle(
                          fontSize: constraints.maxWidth > 600 ? 20 : 16, // Responsive font size
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Numéro de publicité: ${candidature['numPub']}",
                        style: TextStyle(
                          fontSize: constraints.maxWidth > 600 ? 18 : 14, // Responsive font size
                          color: Colors.grey[700],
                        ),
                      ),
                      SizedBox(height: 16),

                      // Responsive buttons for accept and reject
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              _acceptCandidature(candidature['nom']!, candidature['numPub']!, context);
                            },
                            child: Text("Accepter"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF66BB6A),
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              textStyle: TextStyle(
                                fontSize: constraints.maxWidth > 600 ? 18 : 14, // Responsive font size
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: () {
                              _rejectCandidature(candidature['nom']!, candidature['numPub']!, context);
                            },
                            child: Text("Refuser"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFE53935),
                              foregroundColor: Colors.white,                              padding: EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              textStyle: TextStyle(
                                fontSize: constraints.maxWidth > 600 ? 18 : 14, // Responsive font size
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Fonction pour accepter une candidature
  void _acceptCandidature(String nom, String numPub, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Candidature acceptée"),
          content: Text("Vous avez accepté la candidature de $nom pour la publicité n°$numPub."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  // Fonction pour refuser une candidature
  void _rejectCandidature(String nom, String numPub, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Candidature refusée"),
          content: Text("Vous avez refusé la candidature de $nom pour la publicité n°$numPub."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }
}
