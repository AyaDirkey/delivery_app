import 'package:flutter/material.dart';
import 'package:frontend/controller/home/driver/pendning_order_details_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/core/shared/refresh_indicator.dart';
import 'package:frontend/view/widget/home/driver/custom_order_driver_button.dart';
import 'package:frontend/view/widget/home/user/orders/custom_order_product_tile.dart';
import 'package:get/get.dart';

class PendingOrderDetailsPage extends StatelessWidget {
  const PendingOrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PendningOrderDetailsControllerImp());
    return GetBuilder<PendningOrderDetailsControllerImp>(builder: (controller) {
      return Scaffold(
        backgroundColor: AppColor.background,
        appBar: AppBar(
            backgroundColor: AppColor.background,
            centerTitle: true,
            title: Text("check2".tr),
            titleTextStyle: Theme.of(context).textTheme.titleLarge),
        body: AppRefreshIndicator(
          onRefresh: () => controller.showOrder(),
          child: HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: ListView(
                padding: const EdgeInsets.all(15),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomOrderDriverButton(
                        text: "Decline",
                        color: AppColor.redColor,
                        width: 150,
                        onPressed: () {
                          controller.declineOrder();
                        },
                      ),
                      CustomOrderDriverButton(
                        text: "Accept",
                        color: AppColor.greenColor,
                        width: 150,
                        onPressed: () {
                          controller.acceptOrder();
                        },
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  ...List.generate(
                    controller.productsList.length,
                    (index) {
                      return Column(
                        children: [
                          if(index == 0 || controller.productsList[index].shopModel?.id != controller.productsList[index - 1].shopModel?.id)
                          SizedBox(
                            width: Get.width,
                            child: Text(
                              translateDatabase(controller.productsList[index].shopModel?.name, controller.productsList[index].shopModel?.nameAr),
                              style: Theme.of(context).textTheme.titleMedium,
                            )),
                          Container(
                            margin: const EdgeInsets.only(bottom: 20),
                            child: CustomOrderProductTile(
                                productModel: controller.productsList[index]),
                          ),
                        ],
                      );
                    },
                  )
                ],
              )),
        ),
      );
    });
  }
}
