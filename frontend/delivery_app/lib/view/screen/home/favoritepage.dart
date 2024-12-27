import 'package:flutter/material.dart';
import 'package:frontend/controller/favorite_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/homepage/products/products_list.dart';
import 'package:get/get.dart';

class FavoritePage extends StatelessWidget{
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: GetBuilder<FavoriteControllerImp>(
          builder: (controller) =>
            RefreshIndicator(
              onRefresh: () => controller.getFavorites(),
              child: HandlingDataView(
                statusRequest: controller.statusRequest, 
                widget: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: ListView(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 20),
                        child: Text(
                          "hp16".tr,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColor.primaryColor,
                            fontSize: 30
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          "hp17".tr,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      ProductsList(productsList: controller.productsList),
                  ],
                  )
                )
              ),
            )
        ),
    );
  }
}