import 'package:flutter/material.dart';
import 'package:frontend/binding.dart';
import 'package:frontend/core/localization/changelocal.dart';
import 'package:frontend/core/localization/translation.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/view/screen/onboarding.dart';
import 'routes.dart';
import 'package:get/get.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await initialServices();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      translations: AppTranslation(),
      locale: controller.language,
      theme: controller.appTheme,
      home:const OnBoarding(),
      initialBinding: AppBinding(),
      routes: routes,
    );
  }
}

