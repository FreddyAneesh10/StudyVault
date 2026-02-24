import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'widget_theme.dart';

final ThemeData darkThemeData = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.black,
  textTheme: darkTextTheme,

  colorScheme: const ColorScheme.dark().copyWith(
    primary: AppColors.yellow,
    onPrimary: AppColors.black,
  ),

  // AppBar Theme
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.black,
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: AppColors.white),
    titleTextStyle: TextStyle(
      color: AppColors.yellow,
      fontSize: 20,
      fontWeight: FontWeight.bold,
      fontFamily: 'inter',
    ),
    surfaceTintColor: Colors.transparent,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.yellow,
      iconColor: AppColors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: const StadiumBorder(),
      minimumSize: const Size(double.infinity, 50),
    ),
  ),
);
