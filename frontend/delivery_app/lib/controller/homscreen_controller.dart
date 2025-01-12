import 'package:flutter/material.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/model/bottom_appbar_model.dart';
import 'package:frontend/view/screen/home/driver/delivering_orders_page.dart';
import 'package:frontend/view/screen/home/driver/map_driver_page.dart';
import 'package:frontend/view/screen/home/driver/pending_orders_page.dart';
import 'package:frontend/view/screen/home/shared/account/accountpage.dart';
import 'package:frontend/view/screen/home/user/favoritepage.dart';
import 'package:frontend/view/screen/home/user/homepage/homepage.dart';
import 'package:frontend/view/screen/home/user/orders/orderspage.dart';
import 'package:get/get.dart';

abstract class HomeScreenController extends GetxController {
  changePage(int curr);
}

class HomeScreenControllerImp extends HomeScreenController {
  int currentPage = 0;
  AppServices appServices = Get.find();
  bool? isDriver;

  List<BottomAppBarModel> bottomAppBarListUser = [
    BottomAppBarModel(
      title: "ba1",
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      widget: const HomePage(),
    ),
    BottomAppBarModel(
      title: "ba2",
      icon: Icons.favorite_outline,
      selectedIcon: Icons.favorite,
      widget: const FavoritePage(),
    ),
    BottomAppBarModel(
      title: "ba3",
      icon: Icons.list_alt_outlined,
      selectedIcon: Icons.list_alt,
      widget: const OrdersPage(),
    ),
    
    BottomAppBarModel(
      title: "ba4",
      icon: Icons.account_circle_outlined,
      selectedIcon: Icons.home,
      widget: const AccountPage(),
    ),
  ];

  List<BottomAppBarModel> bottomAppBarListDriver = [
    BottomAppBarModel(
      title: "ba5", 
      icon: Icons.home_outlined,
      selectedIcon: Icons.account_circle,
      widget: const PendingOrdersPage(),
    ),
    BottomAppBarModel(
      title: "ba6",
      icon: Icons.delivery_dining_outlined,
      selectedIcon: Icons.delivery_dining,
      widget: const DeliveringOrdersPage(),
    ),
     BottomAppBarModel(
      title: "ba7",
      icon: Icons.location_on_outlined,
      selectedIcon: Icons.location_on,
      widget: const MapDriverPage(),
    ),
    BottomAppBarModel(
      title: "ba4",
      icon: Icons.account_circle_outlined,
      selectedIcon: Icons.account_circle,
      widget: const AccountPage(),
    ),
  ];

  List<BottomAppBarModel> bottomAppBarList = [];

  @override
  changePage(int curr) {
    currentPage = curr;
    update();
  }

  @override
  void onInit() {
    String? type = appServices.sharedPreference.getString("type");
    if(type == "D"){
      isDriver = true;
    }
    else {
      isDriver = false;  
    }
    if (isDriver!) {
      bottomAppBarList = bottomAppBarListDriver;
    } else {
      bottomAppBarList = bottomAppBarListUser;
    }
    super.onInit();
  }
}
