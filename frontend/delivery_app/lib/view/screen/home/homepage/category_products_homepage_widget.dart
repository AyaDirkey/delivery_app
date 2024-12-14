import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:frontend/controller/homepage/category_products_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/homepage/product_tile.dart';
import 'package:get/get.dart';

class CategoryProductsHomepageWidget extends StatelessWidget {
  const CategoryProductsHomepageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CategoryProductsControllerImp());
    return GetBuilder<CategoryProductsControllerImp>(builder: (controller) {
      return HandlingDataView(
        statusRequest: controller.statusRequest,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomeTitle(
                title:
                    "${controller.productsList.length} products match ${controller.categoryName}"),
            GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                shrinkWrap: true,
                mainAxisSpacing: 20,
                crossAxisSpacing: 10,
                childAspectRatio: 0.55,
                children: List.generate(
                  5,
                  (index) {
                    return ProductTile(
                      name: 'Hello',
                      price: 20000,
                      discount: 0.2,
                      image: AppImageAsset.onboarding1,
                      onTap: (){},
                    );
                  },
                ))
          ],
        ),
      );
    });
  }
}
