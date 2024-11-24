import 'package:flutter/material.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/view/screen/auth/login.dart';
import 'package:frontend/view/screen/location.dart';

Map<String, Widget Function(BuildContext)> routes = {
  AppRoute.location: (context) => const ShareLocation(),
  AppRoute.login: (context) => const Login()
};
