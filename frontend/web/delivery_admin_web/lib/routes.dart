import 'package:delivery_admin_web/core/middleware/appmiddleware.dart';
import 'package:delivery_admin_web/view/screen/homepage.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(name: "/", page: () => const HomePage(), 
    middlewares: [AppMiddleware()]
  ),
];