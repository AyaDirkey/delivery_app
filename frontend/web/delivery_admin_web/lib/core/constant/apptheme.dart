import 'package:delivery_admin_web/core/constant/color.dart';
import 'package:flutter/material.dart';

ThemeData themeEnglish = ThemeData(
  fontFamily: "Ariel", 
  hintColor: AppColor.lightGray,
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.bold, 
            fontSize: 32),
    bodyMedium: TextStyle(
              color: AppColor.gray,
              fontSize: 18),
    bodySmall: TextStyle(
              color: AppColor.gray,
              fontSize: 12),
    labelMedium: TextStyle(
              color: AppColor.lightGray,
              fontSize: 16),
    titleLarge: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.bold, 
            fontSize: 25),
    titleMedium: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.bold, 
            fontSize: 25),
    titleSmall: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.bold, 
            fontSize: 20),
  )
);

ThemeData themeArabic = ThemeData(
  fontFamily: "NotoNaskhArabic",
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.bold, 
            fontSize: 32),
    bodyMedium: TextStyle(
              color: AppColor.gray,
              fontSize: 18),
    bodySmall: TextStyle(
              color: AppColor.gray,
              fontSize: 14),
    labelMedium: TextStyle(
              color: AppColor.lightGray,
              fontSize: 16),
    titleLarge: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.bold, 
            fontSize: 25),
    titleMedium: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.bold, 
            fontSize: 25),
    titleSmall: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.bold, 
            fontSize: 20),
  )
);