import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:frontend/controller/homepage/category_products_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/homepage/products/products_list.dart';
import 'package:get/get.dart';

class CategoryProductsHomepageWidget extends StatelessWidget {
  const CategoryProductsHomepageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CategoryProductsControllerImp());
    return GetBuilder<CategoryProductsControllerImp>(builder: (controller) {
      return HandlingDataView(
        statusRequest: controller.statusRequest,
        widget: controller.productsList.isNotEmpty
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomeTitle(
                      title:
                          "${controller.productsList.length} products match ${controller.categoryName}"),
                  ProductsList(productsList: controller.productsList),
                ],
              )
            : Center(
              child: Text("no Products fount mayches books")
            ),
      );
    });
  }
}
