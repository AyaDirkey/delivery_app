import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/shop_products_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class ShopProductsPage extends StatelessWidget{
  const ShopProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    ShopProductsControllerImp controller = Get.put(ShopProductsControllerImp());
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.blackTransparent,
        foregroundColor: AppColor.white,
        centerTitle: true,
        title: Text("${controller.shopDetails!["name"]}"),
      ),
      body: Center(child: Text("Products")),
    );
  }
}