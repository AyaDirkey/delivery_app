import 'package:flutter/material.dart';
import 'package:frontend/controller/home/driver/pendning_order_details_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/refresh_indicator.dart';
import 'package:frontend/view/widget/home/driver/custom_order_driver_button.dart';
import 'package:frontend/view/widget/home/shared/orders/custom_order_product_list.dart';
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
                        text: "decline".tr,
                        color: AppColor.redColor,
                        width: 150,
                        onPressed: () {
                          controller.declineOrder();
                        },
                      ),
                      CustomOrderDriverButton(
                        text: "accept".tr,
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
                  CustomOrderProductList(productsList: controller.productsList,)
                ],
              )),
        ),
      );
    });
  }
}
