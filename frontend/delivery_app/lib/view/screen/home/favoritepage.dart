import 'package:flutter/material.dart';
import 'package:frontend/controller/favorite_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/homepage/products/products_list.dart';
import 'package:get/get.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FavoriteControllerImp>(
        builder: (controller) => RefreshIndicator(
              onRefresh: () => controller.getFavorites(),
              child: HandlingDataView(
                  statusRequest: controller.statusRequest,
                  widget: controller.productsList.isNotEmpty
                      ? Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: ListView(
                            children: [
                              //Title
                              Container(
                                margin: const EdgeInsets.only(top: 20),
                                child: Text(
                                  "fav1".tr,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                          color: AppColor.primaryColor,
                                          fontSize: 30),
                                ),
                              ),
                              //Description
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Text(
                                  "fav2".tr,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                              ProductsList(
                                  productsList: controller.productsList),
                            ],
                          ))
                      : Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(bottom: 20),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                    color: AppColor.background,
                                    borderRadius: BorderRadius.circular(50),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColor.black.withOpacity(0.4),
                                        offset: const Offset(0, 2),
                                        blurRadius: 5,
                                        spreadRadius: 2,
                                      )
                                    ] // Border color
                                    ),
                                child: const Icon(
                                  Icons.favorite_border,
                                  size: 30,
                                  color: AppColor.gray,
                                ),
                              ),
                              Text(
                                "fav3".tr,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        )),
            ));
  }
}
