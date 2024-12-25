import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:frontend/controller/homepage/category_products_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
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
                          "${controller.productsList.length} products match ${controller.categoriesModel!.name}"),
                  ProductsList(productsList: controller.productsList),
                ],
              )
            : SizedBox(
              height: Get.height/2,
              child: Center(
                child: Text(
                  "no product found matches ${controller.categoriesModel!.name}",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColor.lightGray,
                    fontStyle: FontStyle.italic
                  ),
                )
              ),
            ),
      );
    });
  }
}
