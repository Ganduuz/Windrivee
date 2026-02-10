import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<dynamic, ThemeState> {
  // Constructor qui initialise le ThemeState
  ThemeBloc() : super(ThemeState(isDarkMode: false));

  @override
  Stream<ThemeState> mapEventToState(dynamic event) async* {
    // Logique pour gérer les événements et changer l'état
    // Par exemple, modifier isDarkMode si un événement est reçu
    if (event == 'toggle') {
      yield ThemeState(isDarkMode: !state.isDarkMode);
    }
  }
}
