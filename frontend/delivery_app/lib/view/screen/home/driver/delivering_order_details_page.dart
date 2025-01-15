import 'package:flutter/material.dart';
import 'package:frontend/controller/home/driver/delivering_order_details_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/refresh_indicator.dart';
import 'package:frontend/view/widget/home/driver/custom_delivering_user_tile.dart';
import 'package:frontend/view/widget/home/shared/orders/custom_order_product_list.dart';
import 'package:get/get.dart';

class DeliveringOrderDetailsPage extends StatelessWidget {
  const DeliveringOrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(DeliveringOrderDetailsControllerImp());
    return GetBuilder<DeliveringOrderDetailsControllerImp>(
        builder: (controller) {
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
                  CustomDeliveringUserTile(
                    orderModel: controller.orderModel!,
                    onPressedCallButton: () {
                      // launchUrlString("tel://${controller.orderModel?.userModel?.number}");
                      controller.makingPhoneCall();
                    },
                    onPressedArriveButton: () {
                      controller.orderArrived();
                    },
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  CustomOrderProductList(
                    productsList: controller.productsList,
                  )
                ],
              )),
        ),
      );
    });
  }
}
