import 'package:flutter/material.dart';
import '../constant/colors.dart';

ThemeData themArabic = ThemeData(
    floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: Appcolor.babybluecolor),

    appBarTheme: AppBarTheme(backgroundColor: Appcolor.babybluecolor),

  fontFamily: "Cairo",
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
  textTheme: const TextTheme(
    headlineLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    bodyMedium: TextStyle(
      fontSize: 20,
      color: Appcolor.grey,
      fontWeight: FontWeight.bold,
    ),
    bodyLarge: TextStyle(
      fontSize: 26,
      color: Appcolor.grey,
      fontWeight: FontWeight.bold,
    ),
    bodySmall: TextStyle(
      fontSize: 15,
      color: Appcolor.grey,

      //fontWeight: FontWeight.bold,
    ),
  ),
);

ThemeData themEnglish = ThemeData(
  floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: Appcolor.babybluecolor ),
  appBarTheme: AppBarTheme(backgroundColor: Appcolor.babybluecolor),
  //fontFamily: "playfairDisplay",
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
  textTheme: const TextTheme(
    headlineLarge: TextStyle(fontSize: 20,),
    bodyMedium: TextStyle(
      fontSize: 20,
      color: Appcolor.grey,
    
    ),
    bodyLarge: TextStyle(
      fontSize: 20,
      color: Appcolor.grey,
    //  fontWeight: FontWeight.bold,
    ),
    bodySmall: TextStyle(
      fontSize: 15,
      color: Appcolor.grey,

      //fontWeight: FontWeight.bold,
    ),
  ),
);
