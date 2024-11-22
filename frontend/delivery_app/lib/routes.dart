import 'package:flutter/material.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/view/screen/auth/location.dart';

Map<String, Widget Function(BuildContext)> routes = {
  AppRoute.login: (context) => const Login()
};
