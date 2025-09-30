import 'package:flutter/material.dart';
class AppConfigProvider with ChangeNotifier{

  ThemeMode themeMode= ThemeMode.light;
   void changeTheme(ThemeMode newTheme){
     themeMode=newTheme;
     notifyListeners();
   }
   String locale="en";
   void changeLocale(String newLanguage){
     locale=newLanguage;
     notifyListeners();
   }
}