import 'package:flutter/material.dart';

class NavigatorService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // Méthode pour naviguer vers une route donnée
  Future<void> navigateTo(String routeName) async {
    await navigatorKey.currentState?.pushNamed(routeName);
  }

  // Méthode pour revenir en arrière
  void goBack() {
    navigatorKey.currentState?.pop();
  }
}
