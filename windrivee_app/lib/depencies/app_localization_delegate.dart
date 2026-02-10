import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';  // Assurez-vous d'importer cette bibliothèque

class AppLocalizationDelegate extends LocalizationsDelegate<MaterialLocalizations> {
  const AppLocalizationDelegate();

  @override
  bool isSupported(Locale locale) {
    // Vérifie si la langue est supportée
    return ['en', 'fr'].contains(locale.languageCode);
  }

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    // Charge les ressources de localisation pour la langue donnée
    return Future.value(GlobalMaterialLocalizations.delegate.load(locale));
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<MaterialLocalizations> old) {
    return false;
  }
}
