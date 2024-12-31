import 'package:delivery_admin_web/core/services/services.dart';
import 'package:delivery_admin_web/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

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
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Delivery',
      // translations: AppTranslation(),
      // locale: controller.language,
      // theme: controller.appTheme,
      // initialBinding: InitialBinding(),
      getPages: routes,
    );
  }
}
