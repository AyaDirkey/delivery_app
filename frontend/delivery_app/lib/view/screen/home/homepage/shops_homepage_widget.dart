import 'package:flutter/material.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/homepage/shop_tile.dart';
import 'package:get/get.dart';

import '../../../../controller/homepage/shops_controller.dart';

class ShopsHomePageWidget extends StatelessWidget {
  const ShopsHomePageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ShopsControllerImp());
    return GetBuilder<ShopsControllerImp>(
      builder: (controller) =>
       HandlingDataView(
        statusRequest: controller.statusRequest,
         widget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomeTitle(title: "Order from ${controller.shopsList.length} places",),
            ...List.generate(controller.shopsList.length, (index) {
                return ShopTile(
                  title: "${AppLink.imageShops}/${controller.shopsList[index]["image"]}", 
                  image: "${controller.shopsList[index]["name"]}",
                  onTap: (){
                    controller.goToShopProductsPage(index);
                  },
                );
              }
            ),
          ],
        ),
       ),
    );
  }
}