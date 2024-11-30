import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/localization/changelocal.dart';
import 'package:frontend/core/localization/translation.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/view/screen/onboarding.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'routes.dart';
import 'package:get/get.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await initialServices();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      translations: AppTranslation(),
      locale: controller.language,
      theme: ThemeData(
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
                  color: AppColor.white,
                  fontWeight: FontWeight.bold, 
                  fontSize: 32),
          bodyMedium: TextStyle(
                    color: AppColor.gray,
                    fontSize: 18),
        ),
      ),
      home:const OnBoarding(),
      routes: routes,
    );
  }
}

