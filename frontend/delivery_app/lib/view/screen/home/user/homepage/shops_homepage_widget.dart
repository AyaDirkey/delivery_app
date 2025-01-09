import 'package:flutter/material.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/shared/custom_page_navigator.dart';
import 'package:frontend/data/model/shop_model.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/user/homepage/shops/shop_tile.dart';
import 'package:get/get.dart';

import '../../../../../controller/home/user/shops_controller.dart';

class ShopsHomePageWidget extends StatelessWidget {
  const ShopsHomePageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ShopsControllerImp());
    return GetBuilder<ShopsControllerImp>(
      builder: (controller) => HandlingDataView(
        statusRequest: controller.statusRequest,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomeTitle(
              title: "${"hp2".tr} ${controller.shopsList.length} ${"hp3".tr}",
            ),
            ...List.generate(
                controller.shopsList.length,
                (index) {
                  return ShopTile(
                      shopModel:
                          ShopModel.fromJson(controller.shopsList[index]),
                      onTap: () {
                        controller.goToShopDetailsPage(index);
                      });
                }),
                 if(controller.pageModel != null && controller.pageModel!.lastPage! > 1)
                  Center(
                    child: CustomPageNavigator(
                      pageModel: controller.pageModel!,
                      goToPage: controller.goToPage,
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
