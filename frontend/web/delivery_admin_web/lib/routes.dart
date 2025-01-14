import 'package:delivery_admin_web/core/constant/routes.dart';
import 'package:delivery_admin_web/core/middleware/appmiddleware.dart';
import 'package:delivery_admin_web/view/screen/homescreen.dart';
import 'package:delivery_admin_web/view/screen/auth/login_page.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(name: "/", page: () => const LoginPage(), 
    middlewares: [AppMiddleware()]
  ),
  GetPage(name: AppRoute.homescreen, page: () => const HomeScreen()),
];