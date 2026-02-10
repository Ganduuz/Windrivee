class ThemeState {
  final bool isDarkMode;
  final dynamic themeData;  // Utilisation de dynamic pour permettre tout type de donnée

  ThemeState({this.isDarkMode = false, this.themeData});
}
