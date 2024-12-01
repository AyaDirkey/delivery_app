import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

ThemeData themeEnglish = ThemeData(
  fontFamily: "Ariel",
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
            color: AppColor.white,
            fontWeight: FontWeight.bold, 
            fontSize: 32),
    bodyMedium: TextStyle(
              color: AppColor.gray,
              fontSize: 18),
  )
);

ThemeData themeArabic = ThemeData(
  fontFamily: "NotoNaskhArabic",
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
            color: AppColor.white,
            fontWeight: FontWeight.bold, 
            fontSize: 32),
    bodyMedium: TextStyle(
              color: AppColor.gray,
              fontSize: 18),
  )
);