import 'package:flutter/material.dart';
import 'package:frontend/controller/favoritepage_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/homepage/products/products_list.dart';
import 'package:get/get.dart';

class FavoritePage extends StatelessWidget{
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FavoritePageControllerImp());
    return Scaffold(
      backgroundColor: AppColor.background,
      body: GetBuilder<FavoritePageControllerImp>(
          builder: (controller) =>
            HandlingDataView(
              statusRequest: controller.statusRequest, 
              widget: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: ListView(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      child: Text(
                        "Favorite",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 30
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        "All your favorite products in one place",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    ProductsList(productsList: controller.productsList),
                ],
                )
              )
            )
        ),
    );
  }
}