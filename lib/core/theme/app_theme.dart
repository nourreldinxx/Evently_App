import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppTheme {
  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColor.purple,
      onPrimary: AppColor.lightBlue,
      secondary: AppColor.black,
      onSecondary: AppColor.offWhite,
      error: Colors.red,
      onError: Colors.white,
      surface: AppColor.lightBlue,
      onSurface: AppColor.black,
    ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColor.purple,
        foregroundColor: AppColor.lightBlue,
      ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColor.purple,
      selectedItemColor: AppColor.lightBlue,
      unselectedItemColor: AppColor.lightBlue,
      showUnselectedLabels: true,
      showSelectedLabels: true,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColor.purple,
        backgroundColor: AppColor.lightBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColor.purple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: BorderSide(color: AppColor.purple, width: 2),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),),
      appBarTheme: AppBarTheme(
        foregroundColor: AppColor.purple,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        prefixIconColor: AppColor.grey,
        suffixIconColor: AppColor.grey,
        fillColor: AppColor.grey,
        hintStyle: TextStyle(color: AppColor.grey, fontSize: 14),
        contentPadding: EdgeInsets.all(16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColor.grey,width: 2),
        ),
        focusedBorder:  OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColor.grey,width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.red,width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.red,width: 2),
        ),
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(color: AppColor.purple),
        titleMedium: TextStyle(color: AppColor.purple),
        titleSmall: TextStyle(color: AppColor.purple),
        labelLarge: TextStyle(color: AppColor.purple),
        labelMedium: TextStyle(color: AppColor.purple),
        labelSmall: TextStyle(color: AppColor.black),
        bodyLarge: TextStyle(color: AppColor.black),
        bodyMedium: TextStyle(color: AppColor.black),
        bodySmall: TextStyle(color: AppColor.black),
      )
  );




  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColor.purple,
      onPrimary: AppColor.darkPurple,
      secondary: AppColor.offWhite,
      onSecondary: AppColor.darkPurple,
      error: Colors.red,
      onError: Colors.white,
      surface: AppColor.darkPurple,
      onSurface: AppColor.lightBlue,
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColor.purple,
        backgroundColor: AppColor.darkPurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColor.purple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: BorderSide(color: AppColor.purple, width: 2),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
    appBarTheme: AppBarTheme(
      foregroundColor: AppColor.purple,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
    ),
      inputDecorationTheme: InputDecorationTheme(
      filled: false,
        hintStyle: TextStyle(color: AppColor.offWhite, fontSize: 14),
      prefixIconColor: AppColor.offWhite,
      suffixIconColor: AppColor.offWhite,
      fillColor: AppColor.offWhite,
      contentPadding: EdgeInsets.all(16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColor.purple,width: 2),
      ),
        focusedBorder:  OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColor.purple,width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.red,width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.red,width: 2),
        ),
  ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColor.darkPurple,
        foregroundColor: AppColor.offWhite,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColor.darkPurple,
        selectedItemColor: AppColor.offWhite,
        unselectedItemColor: AppColor.offWhite,
        showUnselectedLabels: true,
        showSelectedLabels: true,
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(color: AppColor.purple),
        titleMedium: TextStyle(color: AppColor.purple),
        titleSmall: TextStyle(color: AppColor.purple),
        labelLarge: TextStyle(color: AppColor.purple),
        labelMedium: TextStyle(color: AppColor.purple),
        labelSmall: TextStyle(color: AppColor.purple),
        bodyLarge: TextStyle(color: AppColor.offWhite),
        bodyMedium: TextStyle(color: AppColor.offWhite),
        bodySmall: TextStyle(color: AppColor.offWhite),
  )
  );
}
