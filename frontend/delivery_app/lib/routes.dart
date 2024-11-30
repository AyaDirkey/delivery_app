import 'package:flutter/material.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/view/screen/auth/login.dart';
import 'package:frontend/view/screen/auth/verifycode_signup.dart';
import 'package:frontend/view/screen/location.dart';
import 'package:frontend/view/screen/auth/forgetpassword/forgetpassword.dart';
import 'package:frontend/view/screen/auth/forgetpassword/resetpassword.dart';
import 'package:frontend/view/screen/auth/signup.dart';
import 'package:frontend/view/screen/auth/forgetpassword/success_resetpassword.dart';
import 'package:frontend/view/screen/auth/home_page.dart';
import 'package:frontend/view/screen/auth/forgetpassword/verifycode_resertpassword.dart';

Map<String, Widget Function(BuildContext)> routes = {
  AppRoute.location: (context) => const ShareLocation(),
  AppRoute.login: (context) => const Login(),
  AppRoute.signUp: (context) => const SignUp(),
  AppRoute.forgetPassword: (context) => const ForgetPassword(),
  AppRoute.verfiyCodeResetPassord: (context) => const VerfiyCodeResetPassword(),
  AppRoute.verfiyCodeSignUp: (context) => const VerfiyCodeSignUp(),
  AppRoute.resetPassword: (context) => const ResetPassword(),
  AppRoute.successResetpassword: (context) => const SuccessResetPassword(),
  AppRoute.homePage: (context) => const HomePage(),
};
