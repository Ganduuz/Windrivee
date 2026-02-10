import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/depencies/theme_bloc.dart';
import '/depencies/theme_state.dart';
import 'depencies/pref_utils.dart';
import 'depencies/app_routes.dart';
import 'depencies/navigator_service.dart';
import 'depencies/app_localization_delegate.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefUtils().init(); // Initialisation des préférences

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final NavigatorService navigatorService = NavigatorService();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeBloc(), // Gestion du thème via Bloc
      child: Builder(
        builder: (context) {
          final themeState = context.watch<ThemeBloc>().state;
          return MaterialApp(
            debugShowCheckedModeBanner: false, // Supprime le bandeau "Debug"
            navigatorKey: navigatorService.navigatorKey,
            title: 'Windrivee',
            theme: ThemeData.light().copyWith(
              scaffoldBackgroundColor: Colors.white, // Couleur de fond personnalisée pour le thème clair
            ),
            darkTheme: ThemeData.dark().copyWith(
              scaffoldBackgroundColor: Colors.black, // Couleur de fond personnalisée pour le thème sombre
            ),
            themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            initialRoute: AppRoutes.login, // On démarre directement sur la page de login
            routes: {
              AppRoutes.login: (context) => LoginScreen(), // Rediriger vers LoginScreen
            },
            localizationsDelegates: [
              AppLocalizationDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en', 'US'),
              Locale('fr', 'FR'),
            ],
            localeResolutionCallback: (locale, supportedLocales) {
              for (var supportedLocale in supportedLocales) {
                if (locale != null && supportedLocale.languageCode == locale.languageCode) {
                  return supportedLocale;
                }
              }
              return supportedLocales.first; // Langue par défaut
            },
          );
        },
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('WinDrivee'),backgroundColor: Color(0xFFFFA500)),
      backgroundColor: Colors.white, // Définir une couleur de fond pour la page de login
      body: Center(child: Login()), // Affiche la page de login
    );
  }
}

